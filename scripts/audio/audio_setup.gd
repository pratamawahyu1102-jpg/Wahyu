extends "res://scripts/gameplay/game_flow.gd"

# Setup mikrofon, pemutar contoh suara, dan Web Speech API.

func _setup_microphone() -> void:
	var bus: int = AudioServer.get_bus_index("VoiceCapture")
	if bus == -1:
		AudioServer.add_bus()
		bus = AudioServer.bus_count - 1
		AudioServer.set_bus_name(bus, "VoiceCapture")
	AudioServer.set_bus_mute(bus, false)

	capture = AudioEffectCapture.new()
	capture.buffer_length = 1.0
	AudioServer.add_bus_effect(bus, capture, 0)

	mic_player = AudioStreamPlayer.new()
	var microphone: AudioStreamMicrophone = AudioStreamMicrophone.new()
	mic_player.stream = microphone
	mic_player.bus = "VoiceCapture"
	add_child(mic_player)
	mic_player.play()
	mic_ready = true

func _setup_voice_example_player() -> void:
	voice_example_player = AudioStreamPlayer.new()
	voice_example_player.bus = "Master"
	voice_example_player.volume_db = 2.0
	add_child(voice_example_player)

func _setup_web_stt_if_available() -> void:
	if not OS.has_feature("web"):
		return
	web_stt_callback = JavaScriptBridge.create_callback(_on_web_stt_result)
	var window_obj = JavaScriptBridge.get_interface("window")
	if window_obj == null:
		return
	window_obj.godot_stt_cb = web_stt_callback
	JavaScriptBridge.eval("""
		(function() {
			var SpeechRec = window.SpeechRecognition || window.webkitSpeechRecognition;
			if (!SpeechRec) return;
			var rec = new SpeechRec();
			rec.continuous = true;
			rec.interimResults = false;
			rec.lang = 'en-US';
			rec.onresult = function(event) {
				var transcript = '';
				for (var i = event.resultIndex; i < event.results.length; ++i) {
					if (event.results[i].isFinal) {
						transcript += event.results[i][0].transcript;
					}
				}
				if (transcript !== '' && window.godot_stt_cb) {
					window.godot_stt_cb(transcript);
				}
			};
			rec.onerror = function(e) {};
			rec.onend = function() {
				try { rec.start(); } catch(e) {}
			};
			window.godot_speech_rec = rec;
			try { rec.start(); } catch(e) {}
		})();
	""")

func _on_web_stt_result(args: Array) -> void:
	if args.is_empty() or is_playing_example:
		return
	var transcript: String = str(args[0]).strip_edges()
	if transcript != "":
		_evaluate_spoken_sentence(transcript, maxf(mic_level, 0.35), "Web STT")
