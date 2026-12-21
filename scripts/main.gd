extends "res://scripts/ui/hud_draw.gd"

# VOICE WAR: Sound Attack — Strict Sentence & Pronunciation Coach Edition (Godot 4.x)
# Fitur Utama:
# 1. Serangan HANYA aktif jika pemain mengucapkan KALIMAT PERINTAH dengan tepat.
# 2. Dilengkapi CONTOH SUARA (Voice Example) dalam 3 mode agar pemain mudah menirukan:
#    - 🔊 CONTOH KALIMAT: Membacakan kalimat perintah utuh secara natural.
#    - 🐢 EJA PER KATA: Membacakan kata demi kata secara lambat + sorotan karaoke cara baca.
#    - 🔤 EJA HURUF: Mengeja huruf demi huruf lalu mengucapkan katanya.
# 3. Panduan Cara Baca (Fonetik Indonesia) & Pemenggalan Ejaan Suku Kata di layar.
# 4. Multi-Engine TTS (Godot DisplayServer TTS + Windows System.Speech WAV + Web SpeechSynthesis + Built-in Formant Vocal Guide).
#
# Struktur: main.gd adalah ujung dari rantai 'extends' (lihat folder scripts/).
# Urutan rantai: lihat README.txt (bagian STRUKTUR KODE).
# Semua fungsi & variabel tetap bisa saling memanggil seperti saat masih satu file.

func _ready() -> void:
	_setup_microphone()
	_setup_voice_example_player()
	_setup_web_stt_if_available()
	_build_ui()
	_load_level()
	set_process(true)
	queue_redraw()

func _exit_tree() -> void:
	if stt_thread != null and stt_thread.is_started():
		stt_thread.wait_to_finish()
	if tts_thread != null and tts_thread.is_started():
		tts_thread.wait_to_finish()

func _process(delta: float) -> void:
	_update_voice_example_guide(delta)
	_read_microphone(delta)
	if attack_cooldown > 0.0:
		attack_cooldown -= delta
	if peak_cooldown > 0.0:
		peak_cooldown -= delta
	if enemy_timer > 0.0 and not game_over and not is_playing_example:
		enemy_timer -= delta
	if not game_over and not victory and enemy_timer <= 0.0:
		_enemy_attack()
		enemy_timer = 4.5
	if message_timer > 0.0:
		message_timer -= delta
		if message_timer <= 0.0:
			message_label.text = ""
	flash = maxf(0.0, flash - delta * 4.0)
	shake = maxf(0.0, shake - delta * 5.0)
	hurt_flash = maxf(0.0, hurt_flash - delta * 3.0)
	_update_hp_trails(delta)
	hp_label.text = "HP KAMU %d / %d" % [int(player_hp), int(player_max_hp)]
	enemy_hp_label.text = "MUSUH %d / %d" % [int(enemy_hp), int(enemy_max_hp)]
	queue_redraw()

func _draw() -> void:
	# Seluruh gambar latar HUD ada di ui/hud_draw.gd
	_draw_scene()
