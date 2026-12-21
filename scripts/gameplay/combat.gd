extends "res://scripts/core/game_state.gd"

# Meter volume, serangan pemain, dan serangan musuh.

func _update_meter() -> void:
	mic_label.text = "MIC %d%%" % int(mic_level * 100.0)
	if mic_level >= attack_threshold:
		mic_label.add_theme_color_override("font_color", Color("#fff2a6"))
	else:
		mic_label.add_theme_color_override("font_color", Color("#ffffff"))

func _meter_text() -> String:
	if mic_level < 0.05:
		return "▁▁▁▁▁▁▁▁"
	if mic_level < 0.12:
		return "▂▂▂▂▁▁▁▁"
	if mic_level < 0.25:
		return "▄▄▂▂▂▁▁▁"
	if mic_level < 0.45:
		return "████▃▃▂▁"
	return "████████"

func _voice_attack(volume: float, accuracy: float, matched_sentence: String) -> void:
	attack_cooldown = 0.65
	attacks += 1
	var damage: float = (attack_power + volume * 22.0) * clampf(accuracy, 0.80, 1.20)
	enemy_hp = maxf(0.0, enemy_hp - damage)
	flash = 1.0
	shake = 1.0
	status_label.text = "🔊 KALIMAT TEPAT!  -%d HP" % int(damage)
	message_label.text = "💥 \"%s\" (-%d HP)!" % [matched_sentence, int(damage)]
	message_timer = 1.3

	if enemy_hp <= 0.0:
		victory = true
		game_over = true
		status_label.text = "🏆 MENANG!"
		message_label.text = "Musuh tumbang! Lanjut ke level berikutnya."
		next_button.disabled = false
	else:
		sentence_index = (sentence_index + 1) % _get_current_sentence_list().size()
		_pick_target_sentence(auto_play_example)
	queue_redraw()

func _enemy_attack() -> void:
	var damage: float = 6.0 + float(level_index) * 1.4
	player_hp = maxf(0.0, player_hp - damage)
	status_label.text = "⚠ MUSUH MENYERANG!  -%d HP" % int(damage)
	message_label.text = "Awas! Balas dengan mengucapkan kalimat perintah!"
	message_timer = 0.9
	hurt_flash = 1.0
	shake = 0.7
	if player_hp <= 0.0:
		game_over = true
		victory = false
		status_label.text = "💀 KALAH"
		message_label.text = "Tekan MULAI / ULANG untuk mencoba lagi."
	queue_redraw()

# ============================================================================
# STUB: fungsi di bawah ini DIIMPLEMENTASIKAN di file lain (turunan rantai).
# Hanya ada supaya file ini bisa memanggilnya. Jangan diisi di sini.
# ============================================================================

# -> implementasi asli: gameplay/level_flow.gd
func _get_current_sentence_list() -> Array:
	return []

# -> implementasi asli: gameplay/level_flow.gd
func _pick_target_sentence(_play_example_now: bool = false) -> void:
	pass
