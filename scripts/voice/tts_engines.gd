extends "res://scripts/voice/formant_synth.gd"

# Mesin TTS: Godot TTS, Windows System.Speech (WAV), Web Speech.

func _play_tts_multi_engine(text_to_speak: String, rate_scale: float, mode: int) -> void:
	var played_native_tts: bool = false

	# 1. Coba Web SpeechSynthesis jika berjalan di browser HTML5
	if OS.has_feature("web"):
		var lang_code: String = "id-ID" if use_indonesian else "en-US"
		var safe_js_text: String = text_to_speak.replace("'", "\\'")
		JavaScriptBridge.eval("""
			(function() {
				if ('speechSynthesis' in window) {
					window.speechSynthesis.cancel();
					var u = new SpeechSynthesisUtterance('%s');
					u.lang = '%s';
					u.rate = %.2f;
					window.speechSynthesis.speak(u);
				}
			})();
		""" % [safe_js_text, lang_code, rate_scale])
		played_native_tts = true

	# 2. Coba Godot 4 DisplayServer TTS secara type-safe (Array of Dictionary)
	var all_voices: Array = DisplayServer.tts_get_voices()
	if not all_voices.is_empty():
		var target_lang_prefix: String = "id" if use_indonesian else "en"
		var chosen_voice_id: String = ""
		for v in all_voices:
			if v is Dictionary and v.has("id") and v.has("language"):
				var v_lang: String = str(v["language"]).to_lower()
				if v_lang.begins_with(target_lang_prefix):
					chosen_voice_id = str(v["id"])
					break
		if chosen_voice_id == "" and all_voices[0] is Dictionary and all_voices[0].has("id"):
			chosen_voice_id = str(all_voices[0]["id"])
		if chosen_voice_id != "":
			DisplayServer.tts_stop()
			DisplayServer.tts_speak(text_to_speak, chosen_voice_id, 100, 1.0, rate_scale)
			played_native_tts = true

	# 3. Pada Windows Desktop, jalankan juga System.Speech.Synthesis ke file WAV lalu putar di AudioStreamPlayer
	#    agar suara dijamin keluar langsung dari speaker game Godot.
	if OS.get_name() == "Windows" and not tts_busy:
		if tts_thread != null and tts_thread.is_started():
			tts_thread.wait_to_finish()
		tts_busy = true
		var tts_wav_global: String = ProjectSettings.globalize_path("user://tts_example.wav")
		var ps_rate: int = 0 if mode == 0 else (-3 if mode == 1 else -2)
		tts_thread = Thread.new()
		tts_thread.start(_run_windows_tts_to_wav.bind(text_to_speak, tts_wav_global, ps_rate))
		return

	# 4. Putar Formant Vocal Guide berbasis suku kata di AudioStreamPlayer agar di semua OS
	#    selalu terdengar panduan ritme & vokal kata demi kata!
	if not played_native_tts or mode == 1 or mode == 2:
		var stream: AudioStreamWAV = _synthesize_formant_sentence_stream(mode)
		if stream != null:
			voice_example_player.stop()
			voice_example_player.stream = stream
			voice_example_player.play()

func _run_windows_tts_to_wav(text_to_speak: String, wav_global_path: String, ps_rate: int) -> void:
	var safe_text: String = text_to_speak.replace("'", " ")
	var safe_path: String = wav_global_path.replace("'", "''")
	var ps_cmd: String = (
		"try { " +
		"Add-Type -AssemblyName System.Speech; " +
		"$s = New-Object System.Speech.Synthesis.SpeechSynthesizer; " +
		"$s.Rate = " + str(ps_rate) + "; " +
		"$s.Volume = 100; " +
		"$s.SetOutputToWaveFile('" + safe_path + "'); " +
		"$s.Speak('" + safe_text + "'); " +
		"$s.Dispose(); " +
		"Write-Output 'OK' " +
		"} catch { Write-Output 'FAIL' }"
	)
	var out: Array = []
	var code: int = OS.execute("powershell", ["-NoProfile", "-NonInteractive", "-Command", ps_cmd], out, false)
	var ok: bool = (code == 0 and not out.is_empty() and str(out[0]).strip_edges() == "OK")
	call_deferred("_on_windows_tts_wav_ready", ok)

func _on_windows_tts_wav_ready(success: bool) -> void:
	if tts_thread != null and tts_thread.is_started():
		tts_thread.wait_to_finish()
	tts_busy = false

	if success and FileAccess.file_exists("user://tts_example.wav"):
		var wav_stream: AudioStreamWAV = _load_wav_from_user_file("user://tts_example.wav")
		if wav_stream != null:
			voice_example_player.stop()
			voice_example_player.stream = wav_stream
			voice_example_player.play()
			return

	# Fallback ke Formant Vocal Synthesizer jika file WAV gagal dibuat
	var fallback_stream: AudioStreamWAV = _synthesize_formant_sentence_stream(guide_mode)
	if fallback_stream != null:
		voice_example_player.stop()
		voice_example_player.stream = fallback_stream
		voice_example_player.play()

func _load_wav_from_user_file(path: String) -> AudioStreamWAV:
	var f: FileAccess = FileAccess.open(path, FileAccess.READ)
	if f == null:
		return null
	var bytes: PackedByteArray = f.get_buffer(f.get_length())
	f.close()
	if bytes.size() <= 44:
		return null

	# Baca sample rate & channels dari header WAV standar
	var channels: int = bytes.decode_u16(22)
	var sample_rate: int = bytes.decode_u32(24)
	var bits_per_sample: int = bytes.decode_u16(34)

	# Cari offset chunk "data"
	var data_offset: int = 12
	var data_len: int = bytes.size() - 44
	while data_offset + 8 < bytes.size():
		var chunk_id: String = bytes.slice(data_offset, data_offset + 4).get_string_from_ascii()
		var chunk_size: int = bytes.decode_u32(data_offset + 4)
		if chunk_id == "data":
			data_offset += 8
			data_len = mini(chunk_size, bytes.size() - data_offset)
			break
		data_offset += 8 + chunk_size

	if data_offset >= bytes.size() or data_len <= 0:
		return null

	var stream: AudioStreamWAV = AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS if bits_per_sample == 16 else AudioStreamWAV.FORMAT_8_BITS
	stream.mix_rate = sample_rate if sample_rate > 0 else 22050
	stream.stereo = (channels == 2)
	stream.data = bytes.slice(data_offset, data_offset + data_len)
	return stream
