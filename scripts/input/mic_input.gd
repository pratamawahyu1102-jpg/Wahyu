extends "res://scripts/input/speech_recognition.gd"

# Pembacaan mikrofon, deteksi suara (VAD), dan simpan WAV.

func _read_microphone(delta: float) -> void:
	if not mic_ready or capture == null:
		return
	if not capture.can_get_buffer(512):
		mic_level = lerpf(mic_level, 0.0, 0.25)
		_update_meter()
		_process_vad_state(delta, PackedVector2Array())
		return

	var avail: int = capture.get_frames_available()
	var buffer: PackedVector2Array = capture.get_buffer(avail)
	if buffer.is_empty():
		mic_level = lerpf(mic_level, 0.0, 0.25)
		_update_meter()
		_process_vad_state(delta, PackedVector2Array())
		return

	var sum: float = 0.0
	for sample in buffer:
		sum += sample.length()
	var rms: float = sum / float(buffer.size())
	var level: float = clampf(rms * 4.0, 0.0, 1.0)
	mic_level = lerpf(mic_level, level, 0.45)
	_update_meter()
	_process_vad_state(delta, buffer)

func _process_vad_state(delta: float, buffer: PackedVector2Array) -> void:
	# Jangan merekam mikrofon saat contoh suara sedang diputar agar suara speaker tidak masuk ke mic
	if game_over or victory or stt_busy or is_playing_example:
		return

	if mic_level >= attack_threshold:
		if not is_recording_voice:
			_start_voice_recording(false)
		else:
			silence_timer = 0.0
			active_speech_duration += delta
			utterance_peak_volume = maxf(utterance_peak_volume, mic_level)
			if not in_syllable_peak and peak_cooldown <= 0.0:
				in_syllable_peak = true
				syllable_peaks += 1
				peak_cooldown = 0.14
	else:
		if is_recording_voice and mic_level < attack_threshold * 0.72:
			in_syllable_peak = false

	if is_recording_voice:
		utterance_duration += delta
		var step: int = 2
		var idx: int = 0
		while idx < buffer.size():
			var s: Vector2 = buffer[idx]
			recorded_samples.append((s.x + s.y) * 0.5)
			idx += step

		if mic_level < attack_threshold * 0.78:
			silence_timer += delta
		else:
			silence_timer = 0.0

		if (not manual_ptt_active and silence_timer >= 0.68) or utterance_duration >= 4.8:
			is_recording_voice = false
			manual_ptt_active = false
			ptt_button.text = "🎙 REKAM & CEK KALIMAT"
			if attack_cooldown <= 0.0:
				_finalize_voice_utterance()
			else:
				status_label.text = "🎙 SIAP MENDENGARKAN KALIMAT"

func _finalize_voice_utterance() -> void:
	pending_utt_volume = utterance_peak_volume
	pending_utt_syllables = maxi(1, syllable_peaks)
	pending_utt_duration = utterance_duration

	var min_required_duration: float = maxf(0.45, float(target_word_count) * 0.22)
	if active_speech_duration < 0.25 or utterance_duration < min_required_duration or pending_utt_syllables < maxi(2, target_word_count - 1):
		status_label.text = "❌ BUKAN KALIMAT PERINTAH!"
		spoken_status_label.text = "❌ Suara terlalu singkat (%d suku kata). Klik [🐢 EJA PER KATA] untuk menirukan \"%s\"!" % [pending_utt_syllables, target_sentence]
		spoken_status_label.add_theme_color_override("font_color", Color("#ff9e9e"))
		message_label.text = "Harus mengucapkan kalimat perintah secara lengkap!"
		message_timer = 1.5
		return

	var wav_path: String = "user://voice_utt.wav"
	var sample_rate: int = int(AudioServer.get_mix_rate() / 2.0)
	if _save_samples_to_wav(wav_path, recorded_samples, sample_rate):
		var global_wav_path: String = ProjectSettings.globalize_path(wav_path)
		_start_desktop_stt_thread(global_wav_path)
	else:
		status_label.text = "⚠ GAGAL MEMPROSES AUDIO"

func _save_samples_to_wav(path: String, samples: PackedFloat32Array, sample_rate: int) -> bool:
	if samples.is_empty():
		return false
	var f: FileAccess = FileAccess.open(path, FileAccess.WRITE)
	if f == null:
		return false

	var num_samples: int = samples.size()
	var data_size: int = num_samples * 2
	var file_size: int = 36 + data_size

	f.store_buffer("RIFF".to_ascii_buffer())
	f.store_32(file_size)
	f.store_buffer("WAVE".to_ascii_buffer())
	f.store_buffer("fmt ".to_ascii_buffer())
	f.store_32(16)
	f.store_16(1)
	f.store_16(1)
	f.store_32(sample_rate)
	f.store_32(sample_rate * 2)
	f.store_16(2)
	f.store_16(16)
	f.store_buffer("data".to_ascii_buffer())
	f.store_32(data_size)

	var pcm_bytes: PackedByteArray = PackedByteArray()
	pcm_bytes.resize(data_size)
	for i in range(num_samples):
		var amplified: float = clampf(samples[i] * 3.2, -1.0, 1.0)
		var int_val: int = int(amplified * 32767.0)
		pcm_bytes.encode_s16(i * 2, int_val)

	f.store_buffer(pcm_bytes)
	f.close()
	return true

# ============================================================================
# STUB: fungsi di bawah ini DIIMPLEMENTASIKAN di file lain (turunan rantai).
# Hanya ada supaya file ini bisa memanggilnya. Jangan diisi di sini.
# ============================================================================

# -> implementasi asli: input/manual_input.gd
func _start_voice_recording(_is_manual: bool) -> void:
	pass
