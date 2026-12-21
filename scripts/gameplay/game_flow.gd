extends "res://scripts/input/manual_input.gd"

# Alur game: mulai ulang, kalibrasi, ganti karakter, level berikut.

func _restart_battle() -> void:
	player_hp = player_max_hp
	enemy_hp = enemy_max_hp
	enemy_timer = 4.5
	attack_cooldown = 0.0
	game_over = false
	victory = false
	attacks = 0
	is_recording_voice = false
	manual_ptt_active = false
	ptt_button.text = "🎙 REKAM & CEK KALIMAT"
	recorded_samples.clear()
	status_label.text = "🎙 SIAP MENDENGARKAN KALIMAT"
	status_label.add_theme_color_override("font_color", Color("#8edcff"))
	message_label.text = "Dengarkan contoh lalu tirukan kalimat perintah!"
	spoken_status_label.text = "🗣 Wajib ucapkan kalimat: \"%s\"" % target_sentence
	spoken_status_label.add_theme_color_override("font_color", Color("#a8f0c6"))
	next_button.disabled = true
	if auto_play_example:
		_start_voice_example(0)
	queue_redraw()

func _calibrate() -> void:
	var baseline: float = mic_level
	attack_threshold = clampf(baseline * 1.8 + 0.08, 0.08, 0.45)
	threshold_label.text = "Ambang mic: %d%%" % int(attack_threshold * 100.0)
	message_label.text = "Mic dikalibrasi ✓"
	message_timer = 1.4

func _change_character() -> void:
	character_index = (character_index + 1) % characters.size()
	player_texture = load(str(characters[character_index]["tex"]))
	char_label.text = "HERO: %s" % str(characters[character_index]["name"])
	message_label.text = str(characters[character_index]["name"]) + " siap bertarung!"
	message_timer = 1.2
	queue_redraw()

func _next_level() -> void:
	if not victory:
		return
	level_index = (level_index + 1) % levels.size()
	_load_level()
