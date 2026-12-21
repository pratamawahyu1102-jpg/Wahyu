extends "res://scripts/gameplay/custom_target.gd"

# Speech-to-text desktop (thread) & kandidat grammar.

func _start_desktop_stt_thread(global_wav_path: String) -> void:
	if stt_busy:
		return
	if stt_thread != null and stt_thread.is_started():
		stt_thread.wait_to_finish()

	stt_busy = true
	status_label.text = "⏳ MEMERIKSA KALIMAT SUARA..."
	var candidate_phrases: PackedStringArray = _build_grammar_candidates()
	var lang_code: String = "id-ID" if use_indonesian else "en-US"

	stt_thread = Thread.new()
	stt_thread.start(_run_desktop_stt_worker.bind(global_wav_path, candidate_phrases, lang_code))

func _build_grammar_candidates() -> PackedStringArray:
	var list: PackedStringArray = PackedStringArray()
	list.append(target_sentence)
	for lvl in levels:
		for item in lvl["sentences_en"]:
			var s: String = _normalize_text(str(item["text"]))
			if not list.has(s):
				list.append(s)
		for item in lvl["sentences_id"]:
			var s2: String = _normalize_text(str(item["text"]))
			if not list.has(s2):
				list.append(s2)
	var distractors: Array = [
		"HELLO WORLD", "TESTING ONE TWO THREE", "I DO NOT KNOW", "WAIT A MINUTE",
		"WHAT IS THIS", "RANDOM SOUND", "WRONG SENTENCE", "STOP RIGHT THERE",
		"HALO TES SATU DUA TIGA", "BUKAN KALIMAT ITU", "SUARA ACAK SAJA"
	]
	for d in distractors:
		if not list.has(d):
			list.append(d)
	return list

func _run_desktop_stt_worker(global_wav_path: String, candidates: PackedStringArray, lang_code: String) -> void:
	var recognized: String = ""
	var os_name: String = OS.get_name()

	var script_path: String = ProjectSettings.globalize_path("res://scripts/stt_helper.py")
	if FileAccess.file_exists("res://scripts/stt_helper.py"):
		var py_out: Array = []
		var py_cmd: String = "python3" if os_name != "Windows" else "python"
		var py_code: int = OS.execute(py_cmd, [script_path, global_wav_path, lang_code], py_out, false)
		if py_code == 0 and not py_out.is_empty():
			var py_res: String = str(py_out[0]).strip_edges()
			if py_res != "" and py_res != "NO_SR_LIB":
				recognized = py_res

	if recognized == "" and os_name == "Windows":
		var choices_str: String = ""
		for i in range(candidates.size()):
			var safe_w: String = candidates[i].replace("'", "")
			if i > 0:
				choices_str += ","
			choices_str += "'" + safe_w + "'"
		var safe_path: String = global_wav_path.replace("'", "''")
		var ps_cmd: String = (
			"try { " +
			"Add-Type -AssemblyName System.Speech; " +
			"$rec = New-Object System.Speech.Recognition.SpeechRecognitionEngine; " +
			"$c = New-Object System.Speech.Recognition.Choices; " +
			"$c.Add(@(" + choices_str + ")); " +
			"$gb = New-Object System.Speech.Recognition.GrammarBuilder($c); " +
			"$g = New-Object System.Speech.Recognition.Grammar($gb); " +
			"$rec.LoadGrammar($g); " +
			"$dg = New-Object System.Speech.Recognition.DictationGrammar; " +
			"$rec.LoadGrammar($dg); " +
			"$rec.SetInputToWaveFile('" + safe_path + "'); " +
			"$r = $rec.Recognize(); " +
			"if ($r -and $r.Confidence -ge 0.52) { Write-Output $r.Text } else { Write-Output '' } " +
			"} catch { Write-Output 'STT_UNAVAILABLE' }"
		)
		var out: Array = []
		var exit_code: int = OS.execute("powershell", ["-NoProfile", "-NonInteractive", "-Command", ps_cmd], out, false)
		if exit_code == 0 and not out.is_empty():
			recognized = str(out[0]).strip_edges()

	call_deferred("_on_desktop_stt_completed", recognized)

func _on_desktop_stt_completed(recognized: String) -> void:
	if stt_thread != null and stt_thread.is_started():
		stt_thread.wait_to_finish()
	stt_busy = false

	if game_over or victory:
		return

	if recognized != "" and recognized != "STT_UNAVAILABLE":
		_evaluate_spoken_sentence(recognized, pending_utt_volume, "STT Mikrofon")
	else:
		status_label.text = "❌ KALIMAT TIDAK TERBACA!"
		spoken_status_label.text = "❌ Pengucapan belum terbaca jelas. Klik [🐢 EJA PER KATA] untuk menirukan cara bacanya!"
		spoken_status_label.add_theme_color_override("font_color", Color("#ff9e9e"))
		message_label.text = "Klik [🐢 EJA PER KATA] agar mudah menirukan kalimat!"
		message_timer = 1.8
