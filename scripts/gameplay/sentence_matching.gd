extends "res://scripts/gameplay/combat.gd"

# Evaluasi ucapan: skor kecocokan kalimat, normalisasi, Levenshtein.

func _evaluate_spoken_sentence(spoken_raw: String, volume: float, source_label: String) -> void:
	if game_over or victory:
		return

	var spoken_clean: String = _normalize_text(spoken_raw)
	var target_clean: String = _normalize_text(target_sentence)
	if spoken_clean == "":
		return

	recognized_text = spoken_clean
	var match_score: float = _calculate_sentence_match_score(spoken_clean, target_clean)

	if match_score >= 0.75:
		var accuracy_pct: int = int(clampf(match_score * 100.0, 75.0, 100.0))
		spoken_status_label.text = "✅ [%s] Kalimat Tepat (%d%%): \"%s\"" % [source_label, accuracy_pct, spoken_clean]
		spoken_status_label.add_theme_color_override("font_color", Color("#7dffb3"))
		_voice_attack(volume, match_score, target_clean)
	else:
		spoken_status_label.text = "❌ [%s] Terdeteksi: \"%s\" — BUKAN kalimat perintah \"%s\"!" % [source_label, spoken_clean, target_clean]
		spoken_status_label.add_theme_color_override("font_color", Color("#ff9e9e"))
		status_label.text = "❌ KALIMAT SALAH — TIDAK MENYERANG!"
		message_label.text = "Klik [🐢 EJA PER KATA] untuk berlatih mengeja kalimat ini!"
		message_timer = 1.8

func _calculate_sentence_match_score(spoken: String, target: String) -> float:
	if spoken == target:
		return 1.0
	var spoken_words: PackedStringArray = spoken.split(" ", false)
	var target_words: PackedStringArray = target.split(" ", false)
	if spoken_words.is_empty() or target_words.is_empty():
		return 0.0

	if target_words.size() >= 2 and spoken_words.size() < maxi(2, target_words.size() - 1):
		return 0.0

	var matched_words: int = 0
	for tw in target_words:
		var best_word_sim: float = 0.0
		for sw in spoken_words:
			var w_sim: float = _calculate_text_similarity(sw, tw)
			if w_sim > best_word_sim:
				best_word_sim = w_sim
		if best_word_sim >= 0.75:
			matched_words += 1

	var word_ratio: float = float(matched_words) / float(target_words.size())
	var char_sim: float = _calculate_text_similarity(spoken, target)
	return (word_ratio * 0.65) + (char_sim * 0.35)

func _count_words(sentence_str: String) -> int:
	var parts: PackedStringArray = _normalize_text(sentence_str).split(" ", false)
	return maxi(1, parts.size())

func _normalize_text(t: String) -> String:
	var upper: String = t.to_upper().strip_edges()
	var result: String = ""
	for i in range(upper.length()):
		var ch: String = upper.substr(i, 1)
		if (ch >= "A" and ch <= "Z") or (ch >= "0" and ch <= "9") or ch == " ":
			result += ch
	while result.contains("  "):
		result = result.replace("  ", " ")
	return result.strip_edges()

func _calculate_text_similarity(a: String, b: String) -> float:
	if a == b:
		return 1.0
	if a.is_empty() or b.is_empty():
		return 0.0
	var dist: int = _levenshtein_distance(a, b)
	var max_len: int = maxi(a.length(), b.length())
	return clampf(1.0 - (float(dist) / float(max_len)), 0.0, 1.0)

func _levenshtein_distance(s1: String, s2: String) -> int:
	var m: int = s1.length()
	var n: int = s2.length()
	var dp: Array = []
	for i in range(m + 1):
		var row: Array = []
		row.resize(n + 1)
		dp.append(row)
	for i in range(m + 1):
		dp[i][0] = i
	for j in range(n + 1):
		dp[0][j] = j
	for i in range(1, m + 1):
		for j in range(1, n + 1):
			var cost: int = 0 if s1.substr(i - 1, 1) == s2.substr(j - 1, 1) else 1
			var del_cost: int = int(dp[i - 1][j]) + 1
			var ins_cost: int = int(dp[i][j - 1]) + 1
			var sub_cost: int = int(dp[i - 1][j - 1]) + cost
			dp[i][j] = mini(del_cost, mini(ins_cost, sub_cost))
	return int(dp[m][n])
