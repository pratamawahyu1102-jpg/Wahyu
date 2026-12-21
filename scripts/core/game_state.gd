extends "res://scripts/data/level_data.gd"

# Semua variabel state game (HP, mic, VAD, thread, node UI, dll).

var level_index: int = 0

var character_index: int = 0

var sentence_index: int = 0

var use_indonesian: bool = false

var auto_play_example: bool = true

# Data kalimat perintah aktif beserta panduan pengejaan
var target_sentence: String = "ATTACK THE SLIME NOW"

var target_meaning: String = "Serang slime itu sekarang"

var target_syllables_str: String = "AT-TACK  •  THE  •  SLIME  •  NOW"

var target_phonetic_str: String = "eh-TEK  •  dhe  •  SLAIM  •  NAU"

var target_word_guides: Array = []

var target_word_count: int = 4

var recognized_text: String = ""

# State Pemutar Contoh Voice & Karaoke Pengejaan Kata-demi-Kata
var voice_example_player: AudioStreamPlayer

var is_playing_example: bool = false

var guide_mode: int = 0 # 0 = Normal, 1 = Eja Per Kata (Lambat), 2 = Eja Huruf

var guide_word_index: int = -1

var guide_step_timer: float = 0.0

var guide_step_interval: float = 0.55

var tts_thread: Thread = null

var tts_busy: bool = false

var player_hp: float = 100.0

var enemy_hp: float = 100.0

var player_max_hp: float = 100.0

var enemy_max_hp: float = 100.0

var mic_level: float = 0.0

var attack_threshold: float = 0.12

var attack_cooldown: float = 0.0

var enemy_timer: float = 4.5

var message_timer: float = 0.0

var game_over: bool = false

var victory: bool = false

var mic_ready: bool = false

var capture: AudioEffectCapture

var mic_player: AudioStreamPlayer

var flash: float = 0.0

var shake: float = 0.0

var attack_power: float = 26.0

var attacks: int = 0

# Perekaman segmen suara kalimat (Voice Activity Detection / VAD)
var is_recording_voice: bool = false

var manual_ptt_active: bool = false

var recorded_samples: PackedFloat32Array = PackedFloat32Array()

var silence_timer: float = 0.0

var utterance_duration: float = 0.0

var active_speech_duration: float = 0.0

var utterance_peak_volume: float = 0.0

var syllable_peaks: int = 0

var in_syllable_peak: bool = false

var peak_cooldown: float = 0.0

# Background Thread untuk STT Desktop
var stt_thread: Thread = null

var stt_busy: bool = false

var pending_utt_volume: float = 0.0

var pending_utt_syllables: int = 0

var pending_utt_duration: float = 0.0

# Web Speech API callback reference (untuk HTML5)
var web_stt_callback = null

var bg_texture: Texture2D

var player_texture: Texture2D

var enemy_texture: Texture2D

# UI Nodes
var status_label: Label

var mic_label: Label

var hp_label: Label

var enemy_hp_label: Label

var enemy_name_label: Label

var hint_label: Label

var level_label: Label

var char_label: Label

var message_label: Label

var threshold_label: Label

var target_title_label: Label

var target_sentence_label: Label

var pronunciation_label: Label

var spelling_label: Label

var guide_bg_color: Color = Color(0.06, 0.18, 0.29, 0.95)

var guide_step_label: Label

var spoken_status_label: Label

var voice_input_edit: LineEdit

var custom_target_edit: LineEdit

var start_button: Button

var calibrate_button: Button

var ptt_button: Button

var auto_tts_button: Button

var next_button: Button

var lang_button: Button

var tts_normal_button: Button

var tts_slow_button: Button

var tts_spell_button: Button

var skip_sentence_button: Button

# Efek visual HUD
var hurt_flash: float = 0.0

var trail_player_hp: float = 100.0

var trail_enemy_hp: float = 100.0
