extends "res://scripts/ui/ui_theme.gd"

# Pembuatan seluruh UI (label, tombol, input) lewat kode.
# Semua panel/latar digambar di hud_draw.gd (lewat _draw), di sini hanya teks & kontrol.
# Posisi mengacu ke konstanta R_* di ui_theme.gd.

func _build_ui() -> void:
	_build_styles()

	# ============================================================ HUD ATAS
	# Kartu pemain (kiri)
	char_label = _label_box("PEMAIN", Rect2(38, 20, 354, 18), 13, C_CYAN)
	add_child(char_label)
	hp_label = _label_box("HP KAMU 100 / 100", Rect2(38, 38, 354, 22), 16, C_TEXT, HORIZONTAL_ALIGNMENT_LEFT, VERTICAL_ALIGNMENT_TOP, 3)
	add_child(hp_label)

	# Kartu musuh (kanan, rata kanan agar simetris)
	enemy_name_label = _label_box("MUSUH", Rect2(888, 20, 354, 18), 13, C_RED, HORIZONTAL_ALIGNMENT_RIGHT)
	add_child(enemy_name_label)
	enemy_hp_label = _label_box("MUSUH 100 / 100", Rect2(888, 38, 354, 22), 16, Color(1.0, 0.86, 0.88), HORIZONTAL_ALIGNMENT_RIGHT, VERTICAL_ALIGNMENT_TOP, 3)
	add_child(enemy_hp_label)

	# Kartu tengah: judul level, status, mic
	level_label = _label_box("VOICE WAR", Rect2(432, 17, 416, 22), 16, C_GOLD, HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_TOP, 3)
	add_child(level_label)
	status_label = _label_box("🎙 SIAP MENDENGARKAN KALIMAT", Rect2(432, 40, 416, 22), 14, Color("#8edcff"), HORIZONTAL_ALIGNMENT_CENTER)
	add_child(status_label)
	mic_label = _label_box("MIC 0%", Rect2(436, 64, 60, 18), 12, C_TEXT, HORIZONTAL_ALIGNMENT_LEFT, VERTICAL_ALIGNMENT_CENTER)
	add_child(mic_label)
	threshold_label = _label_box("Ambang mic: 12%", Rect2(722, 64, 128, 18), 11, C_MUTED, HORIZONTAL_ALIGNMENT_RIGHT, VERTICAL_ALIGNMENT_CENTER)
	add_child(threshold_label)

	# ============================================================ KARTU KALIMAT PERINTAH
	target_title_label = _label_box("📜 KALIMAT PERINTAH YANG WAJIB DIUCAPKAN", Rect2(300, 122, 680, 18), 12, C_CYAN, HORIZONTAL_ALIGNMENT_CENTER)
	add_child(target_title_label)

	target_sentence_label = _label_box("\"ATTACK THE SLIME NOW\"", Rect2(320, 142, 640, 80), 30, C_GOLD, HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_CENTER, 5)
	target_sentence_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	add_child(target_sentence_label)

	pronunciation_label = _label_box("🗣 Cara Baca:  eh-TEK  •  dhe  •  SLAIM  •  NAU", Rect2(320, 224, 640, 26), 17, C_GREEN, HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_CENTER, 2)
	add_child(pronunciation_label)

	spelling_label = _label_box("🔤 Ejaan:  AT-TACK • THE • SLIME • NOW", Rect2(320, 252, 640, 34), 12, Color("#c8e6ff"), HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_CENTER)
	spelling_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	add_child(spelling_label)

	# Bar sorotan karaoke (latarnya digambar di hud_draw.gd memakai guide_bg_color)
	guide_step_label = _label_box("💡 Klik 🔊 CONTOH KALIMAT atau 🐢 EJA PER KATA untuk menirukan cara bacanya!", Rect2(324, 296, 632, 36), 13, Color("#fff59e"), HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_CENTER)
	add_child(guide_step_label)

	spoken_status_label = _label_box("🎙 Kalimat Terdeteksi: (belum ada — dengarkan contoh lalu tirukan ke mikrofon)", Rect2(316, 357, 648, 40), 13, Color("#a8f0c6"), HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_CENTER)
	spoken_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	add_child(spoken_status_label)

	# ============================================================ TOMBOL CONTOH SUARA
	tts_normal_button = _button("🔊 CONTOH KALIMAT", Rect2(300, 406, 161, 38), C_CYAN, 12)
	tts_normal_button.pressed.connect(func(): _start_voice_example(0))
	add_child(tts_normal_button)

	tts_slow_button = _button("🐢 EJA PER KATA", Rect2(473, 406, 161, 38), C_GREEN, 12)
	tts_slow_button.pressed.connect(func(): _start_voice_example(1))
	add_child(tts_slow_button)

	tts_spell_button = _button("🔤 EJA HURUF", Rect2(646, 406, 161, 38), C_PURPLE, 12)
	tts_spell_button.pressed.connect(func(): _start_voice_example(2))
	add_child(tts_spell_button)

	skip_sentence_button = _button("🔄 GANTI KALIMAT", Rect2(819, 406, 161, 38), C_GOLD, 12)
	skip_sentence_button.pressed.connect(_next_target_sentence)
	add_child(skip_sentence_button)

	# ============================================================ KARTU INPUT
	var input_lbl: Label = _label_box("🎙 TRANSKRIPSI SUARA / VOICE TYPING OS (Win+H)", Rect2(316, 457, 460, 22), 11, C_MUTED, HORIZONTAL_ALIGNMENT_LEFT, VERTICAL_ALIGNMENT_CENTER)
	add_child(input_lbl)

	lang_button = _button("🌐 BAHASA: INGGRIS", Rect2(800, 457, 164, 24), Color(0.62, 0.72, 0.82), 11)
	lang_button.pressed.connect(_toggle_language)
	add_child(lang_button)

	voice_input_edit = LineEdit.new()
	voice_input_edit.position = Vector2(316, 485)
	voice_input_edit.size = Vector2(520, 26)
	voice_input_edit.placeholder_text = "Tirukan kalimat perintah ke mic (atau gunakan Win+H di sini)..."
	_style_edit(voice_input_edit, 12)
	voice_input_edit.text_submitted.connect(_on_voice_text_submitted)
	voice_input_edit.text_changed.connect(_on_voice_text_changed)
	add_child(voice_input_edit)

	var verify_btn: Button = _button("CEK KALIMAT", Rect2(844, 485, 120, 26), C_CYAN, 11)
	verify_btn.pressed.connect(func(): _on_voice_text_submitted(voice_input_edit.text))
	add_child(verify_btn)

	custom_target_edit = LineEdit.new()
	custom_target_edit.position = Vector2(316, 515)
	custom_target_edit.size = Vector2(520, 26)
	custom_target_edit.placeholder_text = "Atur kalimat perintah baru (otomatis dibuatkan contoh suara & ejaan)..."
	_style_edit(custom_target_edit, 12)
	custom_target_edit.text_submitted.connect(_on_custom_target_submitted)
	add_child(custom_target_edit)

	var set_custom_btn: Button = _button("UBAH PERINTAH", Rect2(844, 515, 120, 26), C_PURPLE, 11)
	set_custom_btn.pressed.connect(func(): _on_custom_target_submitted(custom_target_edit.text))
	add_child(set_custom_btn)

	# ============================================================ PESAN & PETUNJUK
	message_label = _label_box("", Rect2(300, 554, 680, 32), 20, Color("#fff2a6"), HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_CENTER, 5)
	add_child(message_label)

	hint_label = _label_box("❗ Wajib menirukan kalimat perintah! Klik 🐢 EJA PER KATA jika ingin dibimbing kata demi kata.", Rect2(240, 590, 800, 22), 12, Color(1.0, 0.70, 0.72), HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_CENTER)
	add_child(hint_label)

	# ============================================================ KONTROL BAWAH
	start_button = _button("▶  MULAI / ULANG", Rect2(36, 631, 170, 52), C_GREEN, 14)
	start_button.pressed.connect(_restart_battle)
	add_child(start_button)

	calibrate_button = _button("🎙 KALIBRASI MIC", Rect2(214, 631, 170, 52), C_CYAN, 13)
	calibrate_button.pressed.connect(_calibrate)
	add_child(calibrate_button)

	var char_button: Button = _button("GANTI KARAKTER", Rect2(392, 631, 140, 52), C_PURPLE, 12)
	char_button.pressed.connect(_change_character)
	add_child(char_button)

	ptt_button = _button("🎙 REKAM & CEK KALIMAT", Rect2(R_PTT.position, R_PTT.size), C_RED, 13)
	ptt_button.pressed.connect(_toggle_manual_recording)
	add_child(ptt_button)

	auto_tts_button = _button("🔔 AUTO CONTOH: ON", Rect2(778, 631, 190, 52), C_GOLD, 13)
	auto_tts_button.pressed.connect(_toggle_auto_tts)
	add_child(auto_tts_button)

	next_button = _button("LEVEL BERIKUT ▶", Rect2(1076, 631, 168, 52), C_GOLD, 13)
	next_button.pressed.connect(_next_level)
	next_button.disabled = true
	add_child(next_button)

	var footer: Label = _label_box("Dengarkan contoh pengucapan lewat 🔊 / 🐢 / 🔤, lalu tirukan kalimatnya ke mikrofon untuk menyerang musuh.", Rect2(20, 697, 1240, 18), 11, Color(0.56, 0.68, 0.78), HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_CENTER)
	add_child(footer)

# ---------------------------------------------------------------- Helper pembuat kontrol
func _label_box(text_value: String, rect: Rect2, size_px: int, color: Color, h_align: HorizontalAlignment = HORIZONTAL_ALIGNMENT_LEFT, v_align: VerticalAlignment = VERTICAL_ALIGNMENT_TOP, outline_px: int = 0) -> Label:
	var l: Label = Label.new()
	l.text = text_value
	l.position = rect.position
	l.size = rect.size
	l.horizontal_alignment = h_align
	l.vertical_alignment = v_align
	l.add_theme_font_size_override("font_size", size_px)
	l.add_theme_color_override("font_color", color)
	l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.55))
	l.add_theme_constant_override("shadow_offset_x", 1)
	l.add_theme_constant_override("shadow_offset_y", 1)
	if outline_px > 0:
		l.add_theme_constant_override("outline_size", outline_px)
		l.add_theme_color_override("font_outline_color", Color(0.02, 0.04, 0.10, 0.95))
	return l

func _button(text_value: String, rect: Rect2, accent: Color, font_size: int = 12) -> Button:
	var b: Button = Button.new()
	b.text = text_value
	b.position = rect.position
	b.size = rect.size
	_style_button(b, accent, font_size)
	return b
