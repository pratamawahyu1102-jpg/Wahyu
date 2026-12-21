extends "res://scripts/voice/voice_example.gd"

# Memuat level, memilih kalimat target, bahasa, dan auto-contoh.

func _load_level() -> void:
	var data: Dictionary = levels[level_index]
	bg_texture = load(str(data["bg"]))
	player_texture = load(str(characters[character_index]["tex"]))
	enemy_texture = load(str(data["enemy_tex"]))
	level_label.text = "VOICE WAR  •  LEVEL %d — %s" % [level_index + 1, str(data["name"])]
	char_label.text = "HERO: %s" % str(characters[character_index]["name"])
	enemy_name_label.text = "👾 " + str(data["enemy"]).to_upper()
	message_label.text = "LAWAN: %s" % str(data["enemy"])
	player_hp = player_max_hp
	enemy_hp = enemy_max_hp
	enemy_timer = 4.5
	game_over = false
	victory = false
	next_button.disabled = true
	sentence_index = 0
	_pick_target_sentence(auto_play_example)
	queue_redraw()

func _get_current_sentence_list() -> Array:
	var data: Dictionary = levels[level_index]
	if use_indonesian:
		return data["sentences_id"]
	return data["sentences_en"]

func _pick_target_sentence(play_example_now: bool = false) -> void:
	var sentence_list: Array = _get_current_sentence_list()
	if sentence_list.is_empty():
		return
	sentence_index = sentence_index % sentence_list.size()
	var entry: Dictionary = sentence_list[sentence_index]
	target_sentence = _normalize_text(str(entry["text"]))
	target_meaning = str(entry["meaning"])
	target_syllables_str = str(entry["syllables"])
	target_phonetic_str = str(entry["phonetic"])
	target_word_guides = entry["words"]
	target_word_count = _count_words(target_sentence)
	_update_target_ui()
	if play_example_now:
		_start_voice_example(0)

func _next_target_sentence() -> void:
	var sentence_list: Array = _get_current_sentence_list()
	if sentence_list.is_empty():
		return
	sentence_index = (sentence_index + 1) % sentence_list.size()
	_pick_target_sentence(auto_play_example)
	spoken_status_label.text = "🗣 Kalimat baru! Dengarkan contoh suara lalu tirukan: \"%s\"" % target_sentence
	spoken_status_label.add_theme_color_override("font_color", Color("#a8f0c6"))

func _update_target_ui() -> void:
	target_sentence_label.text = "\"" + target_sentence + "\""
	pronunciation_label.text = "🗣 Cara Baca:   " + target_phonetic_str
	spelling_label.text = "🔤 Ejaan:  %s   •   Arti: %s" % [target_syllables_str, target_meaning]
	guide_step_label.text = "💡 Klik [🔊 CONTOH KALIMAT] atau [🐢 EJA PER KATA] untuk menirukan cara pengejaannya!"
	guide_step_label.add_theme_color_override("font_color", Color("#fff59e"))
	guide_bg_color = Color(0.06, 0.18, 0.29, 0.95)

func _toggle_language() -> void:
	use_indonesian = not use_indonesian
	if use_indonesian:
		lang_button.text = "🌐 BAHASA: INDONESIA"
	else:
		lang_button.text = "🌐 BAHASA: INGGRIS"
	if OS.has_feature("web"):
		var lang_code: String = "id-ID" if use_indonesian else "en-US"
		JavaScriptBridge.eval("if (window.godot_speech_rec) { window.godot_speech_rec.lang = '" + lang_code + "'; }")
	sentence_index = 0
	_pick_target_sentence(auto_play_example)
	message_label.text = "Bahasa kalimat perintah diubah!"
	message_timer = 1.2

func _toggle_auto_tts() -> void:
	auto_play_example = not auto_play_example
	if auto_play_example:
		auto_tts_button.text = "🔔 AUTO CONTOH: ON"
		message_label.text = "Contoh suara otomatis: AKTIF"
	else:
		auto_tts_button.text = "🔕 AUTO CONTOH: OFF"
		message_label.text = "Contoh suara otomatis: NONAKTIF"
	message_timer = 1.2
