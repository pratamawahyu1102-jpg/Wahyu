extends "res://scripts/input/mic_input.gd"

# Input teks manual & tombol rekam manual (push-to-talk).

func _on_voice_text_changed(new_text: String) -> void:
	var cleaned: String = _normalize_text(new_text)
	var target_clean: String = _normalize_text(target_sentence)
	if cleaned != "" and cleaned == target_clean and not game_over and not victory:
		var vol: float = maxf(mic_level, attack_threshold + 0.15)
		voice_input_edit.text = ""
		_evaluate_spoken_sentence(target_sentence, vol, "Transkripsi Suara")

func _on_voice_text_submitted(submitted_text: String) -> void:
	var cleaned: String = submitted_text.strip_edges()
	if cleaned == "":
		return
	voice_input_edit.text = ""
	voice_input_edit.release_focus()
	var vol: float = maxf(mic_level, attack_threshold + 0.15)
	_evaluate_spoken_sentence(cleaned, vol, "Transkripsi Suara")

func _toggle_manual_recording() -> void:
	if game_over or victory or stt_busy:
		return
	if is_playing_example:
		is_playing_example = false
		DisplayServer.tts_stop()
		voice_example_player.stop()
	if not is_recording_voice:
		_start_voice_recording(true)
		ptt_button.text = "⏹ SELESAI BICARA (CEK)"
	else:
		manual_ptt_active = false
		is_recording_voice = false
		ptt_button.text = "🎙 REKAM & CEK KALIMAT"
		if utterance_duration >= 0.35 and attack_cooldown <= 0.0:
			_finalize_voice_utterance()
		else:
			status_label.text = "⚠ REKAMAN TERLALU SINGKAT"
			spoken_status_label.text = "❌ Rekaman terlalu singkat untuk sebuah kalimat perintah!"
			spoken_status_label.add_theme_color_override("font_color", Color("#ff9e9e"))

func _start_voice_recording(is_manual: bool) -> void:
	is_recording_voice = true
	manual_ptt_active = is_manual
	recorded_samples.clear()
	silence_timer = 0.0
	utterance_duration = 0.0
	active_speech_duration = 0.0
	utterance_peak_volume = maxf(mic_level, attack_threshold)
	syllable_peaks = 1
	in_syllable_peak = true
	peak_cooldown = 0.14
	status_label.text = "🎙 MENDENGARKAN KALIMAT..."
	spoken_status_label.text = "🎙 Sedang merekam... Tirukan: \"%s\" (%s)" % [target_sentence, target_phonetic_str]
	spoken_status_label.add_theme_color_override("font_color", Color("#ffe866"))
