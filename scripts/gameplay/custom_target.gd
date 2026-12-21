extends "res://scripts/gameplay/level_flow.gd"

# Kalimat perintah kustom & pembuat ejaan suku kata otomatis.

# ============================================================================
# KUSTOMISASI KALIMAT PERINTAH & PEMBUAT EJAAN OTOMATIS
# ============================================================================
func _on_custom_target_submitted(new_text: String) -> void:
	var cleaned: String = _normalize_text(new_text)
	if cleaned == "":
		return
	target_sentence = cleaned
	target_meaning = "Kalimat Perintah Kustom"
	target_word_guides = _generate_word_guides_for_sentence(cleaned)
	target_word_count = target_word_guides.size()

	var syl_arr: PackedStringArray = PackedStringArray()
	var pho_arr: PackedStringArray = PackedStringArray()
	for wg in target_word_guides:
		syl_arr.append(str(wg["s"]))
		pho_arr.append(str(wg["p"]))
	target_syllables_str = "  •  ".join(syl_arr)
	target_phonetic_str = "  •  ".join(pho_arr)

	_update_target_ui()
	custom_target_edit.text = ""
	custom_target_edit.release_focus()
	spoken_status_label.text = "🗣 Perintah kustom aktif! Dengarkan contoh lalu tirukan: \"%s\"" % target_sentence
	spoken_status_label.add_theme_color_override("font_color", Color("#ffe866"))
	message_label.text = "Kalimat Perintah & Contoh Suara Diperbarui ✓"
	message_timer = 1.4
	if auto_play_example:
		_start_voice_example(0)

func _generate_word_guides_for_sentence(sentence_str: String) -> Array:
	var words: PackedStringArray = sentence_str.split(" ", false)
	var guides: Array = []
	for w in words:
		var syl: String = _auto_hyphenate_word(w)
		guides.append({
			"w": w,
			"s": syl,
			"p": syl.to_lower()
		})
	return guides

func _auto_hyphenate_word(word_str: String) -> String:
	if word_str.length() <= 3:
		return word_str
	var vowels: String = "AEIOUY"
	var out: String = ""
	var since_break: int = 0
	for i in range(word_str.length()):
		var ch: String = word_str.substr(i, 1)
		out += ch
		since_break += 1
		if vowels.contains(ch) and i < word_str.length() - 2 and since_break >= 2:
			var next_ch: String = word_str.substr(i + 1, 1)
			if not vowels.contains(next_ch):
				out += "-"
				since_break = 0
	return out
