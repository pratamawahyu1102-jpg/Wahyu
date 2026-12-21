extends "res://scripts/voice/tts_engines.gd"

# Pemutar contoh suara & sorotan karaoke kata demi kata.

# ============================================================================
# SISTEM CONTOH SUARA (VOICE EXAMPLE) & PEMANDU PENGEJAAN KATA DEMI KATA
# ============================================================================
func _start_voice_example(mode: int) -> void:
	if target_word_guides.is_empty():
		return

	# Hentikan rekaman mikrofon sementara agar contoh suara speaker tidak terekam sebagai serangan
	is_recording_voice = false
	manual_ptt_active = false
	ptt_button.text = "🎙 REKAM & CEK KALIMAT"

	guide_mode = mode
	is_playing_example = true
	guide_word_index = 0

	if mode == 0:
		guide_step_interval = 0.52
		status_label.text = "🔊 MEMUTAR CONTOH KALIMAT..."
		message_label.text = "🔊 Dengarkan contoh kalimat, lalu tirukan!"
	elif mode == 1:
		guide_step_interval = 1.25
		status_label.text = "🐢 MENGEJA PER KATA (LAMBAT)..."
		message_label.text = "🐢 Ikuti dan tirukan pengucapan setiap kata!"
	else:
		guide_step_interval = 1.85
		status_label.text = "🔤 MENGEJA HURUF DEMI HURUF..."
		message_label.text = "🔤 Perhatikan ejaan huruf dan cara bacanya!"

	message_timer = float(target_word_guides.size()) * guide_step_interval + 0.5
	guide_step_timer = guide_step_interval
	_highlight_current_guide_word()

	# Putar suara menggunakan mesin TTS berlapis + Formant Vocal Guide
	var speech_text: String = _build_tts_speech_string(mode)
	var rate_scale: float = 0.95 if mode == 0 else (0.70 if mode == 1 else 0.78)
	_play_tts_multi_engine(speech_text, rate_scale, mode)

func _build_tts_speech_string(mode: int) -> String:
	if mode == 0:
		return target_sentence.to_lower()
	elif mode == 1:
		# Jeda koma antar-kata agar terdengar terpisah dengan jelas untuk ditirukan
		var parts: PackedStringArray = PackedStringArray()
		for item in target_word_guides:
			parts.append(str(item["w"]).to_lower())
		return ", ".join(parts)
	else:
		# Mode 2: Eja huruf per kata lalu ucapkan katanya
		var spell_parts: PackedStringArray = PackedStringArray()
		for item in target_word_guides:
			var w: String = str(item["w"])
			var letters: PackedStringArray = PackedStringArray()
			for i in range(w.length()):
				letters.append(w.substr(i, 1))
			spell_parts.append("-".join(letters) + ", " + w.to_lower())
		return "; ".join(spell_parts)

func _highlight_current_guide_word() -> void:
	if guide_word_index < 0 or guide_word_index >= target_word_guides.size():
		return
	var item: Dictionary = target_word_guides[guide_word_index]
	var w: String = str(item["w"])
	var s: String = str(item["s"])
	var p: String = str(item["p"])
	var total: int = target_word_guides.size()

	guide_bg_color = Color(0.12, 0.32, 0.48, 0.98)
	if guide_mode == 0:
		guide_step_label.text = "🔊 Mengucapkan [%d/%d]:   \"%s\"   👉   Cara Baca:  %s   (Ejaan: %s)" % [guide_word_index + 1, total, w, p, s]
	elif guide_mode == 1:
		guide_step_label.text = "🐢 Tirukan Kata [%d/%d]:   \"%s\"   👉   Baca:  \"%s\"   (Suku Kata: %s)" % [guide_word_index + 1, total, w, p, s]
	else:
		var spelled_letters: String = ""
		for i in range(w.length()):
			if i > 0:
				spelled_letters += "-"
			spelled_letters += w.substr(i, 1)
		guide_step_label.text = "🔤 Eja Huruf [%d/%d]:   %s   ➡   \"%s\"   (Baca: \"%s\")" % [guide_word_index + 1, total, spelled_letters, w, p]
	guide_step_label.add_theme_color_override("font_color", Color("#ffe866"))

	# Tampilkan juga kalimat dengan penanda kurung siku pada kata yang sedang aktif
	var highlighted_sentence: String = ""
	for idx in range(target_word_guides.size()):
		var word_str: String = str(target_word_guides[idx]["w"])
		if idx > 0:
			highlighted_sentence += " "
		if idx == guide_word_index:
			highlighted_sentence += "【" + word_str + "】"
		else:
			highlighted_sentence += word_str
	target_sentence_label.text = highlighted_sentence

func _update_voice_example_guide(delta: float) -> void:
	if not is_playing_example:
		return
	guide_step_timer -= delta
	if guide_step_timer <= 0.0:
		guide_word_index += 1
		if guide_word_index < target_word_guides.size():
			guide_step_timer = guide_step_interval
			_highlight_current_guide_word()
		else:
			is_playing_example = false
			guide_word_index = -1
			target_sentence_label.text = "\"" + target_sentence + "\""
			guide_bg_color = Color(0.06, 0.18, 0.29, 0.95)
			guide_step_label.text = "✅ Contoh selesai! Sekarang giliranmu menirukan: \"%s\"" % target_sentence
			guide_step_label.add_theme_color_override("font_color", Color("#7dffb3"))
			status_label.text = "🎙 GILIRANMU: TIRUKAN KALIMAT!"
