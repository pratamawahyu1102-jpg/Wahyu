extends "res://scripts/gameplay/sentence_matching.gd"

# Sintesis suara vokal formant (cadangan jika tidak ada TTS).

# Sintesis Suara Vokal Formant (Memodelkan frekuensi vokal A/E/I/O/U & konsonan per suku kata)
# Menghasilkan suara panduan suku kata yang nyata jika OS tidak memiliki engine TTS.
func _synthesize_formant_sentence_stream(mode: int) -> AudioStreamWAV:
	var mix_rate: int = 22050
	var pcm_samples: PackedFloat32Array = PackedFloat32Array()
	var word_dur: float = 0.42 if mode == 0 else (0.78 if mode == 1 else 1.10)
	var pause_dur: float = 0.10 if mode == 0 else (0.45 if mode == 1 else 0.65)

	for w_idx in range(target_word_guides.size()):
		var item: Dictionary = target_word_guides[w_idx]
		var syl_text: String = str(item["s"])
		var syl_parts: PackedStringArray = syl_text.split("-", false)
		if syl_parts.is_empty():
			syl_parts = PackedStringArray([str(item["w"])])

		var syl_dur: float = maxf(0.16, word_dur / float(syl_parts.size()))
		for s_idx in range(syl_parts.size()):
			var syl: String = syl_parts[s_idx].to_upper()
			var stressed: bool = (s_idx == 0 or syl_parts.size() == 1)
			_append_formant_syllable(pcm_samples, syl, syl_dur, stressed, mix_rate)
			# Jeda mikro antar-suku kata
			var gap_samples: int = int(0.035 * float(mix_rate))
			for _g in range(gap_samples):
				pcm_samples.append(0.0)

		# Jeda antar-kata
		var word_gap: int = int(pause_dur * float(mix_rate))
		for _wg in range(word_gap):
			pcm_samples.append(0.0)

	var data_bytes: PackedByteArray = PackedByteArray()
	data_bytes.resize(pcm_samples.size() * 2)
	for i in range(pcm_samples.size()):
		var v: int = int(clampf(pcm_samples[i], -1.0, 1.0) * 32767.0)
		data_bytes.encode_s16(i * 2, v)

	var stream: AudioStreamWAV = AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = mix_rate
	stream.stereo = false
	stream.data = data_bytes
	return stream

func _append_formant_syllable(out: PackedFloat32Array, syl: String, duration: float, stressed: bool, mix_rate: int) -> void:
	# Tentukan frekuensi Formant (F1, F2) berdasarkan huruf vokal utama dalam suku kata
	var f1: float = 730.0
	var f2: float = 1090.0
	if syl.contains("I") or syl.contains("EE") or syl.contains("EA"):
		f1 = 300.0
		f2 = 2200.0
	elif syl.contains("E"):
		f1 = 530.0
		f2 = 1840.0
	elif syl.contains("O"):
		f1 = 500.0
		f2 = 900.0
	elif syl.contains("U") or syl.contains("OO"):
		f1 = 330.0
		f2 = 850.0

	var f0_base: float = 165.0 if stressed else 142.0
	var has_sibilant: bool = syl.begins_with("S") or syl.begins_with("SH") or syl.begins_with("C") or syl.begins_with("F")
	var num_samples: int = int(duration * float(mix_rate))

	for i in range(num_samples):
		var t: float = float(i) / float(mix_rate)
		var progress: float = float(i) / float(maxi(1, num_samples))
		var env: float = sin(progress * PI)
		env = clampf(env * 1.35, 0.0, 1.0)

		var sample_val: float = 0.0
		# Konsonan awal (desis lembut di 15% pertama suku kata)
		if has_sibilant and progress < 0.16:
			sample_val += (sin(t * 9500.0) * sin(t * 4300.0)) * 0.22

		# Glottal pulse + Formant F1 & F2 agar terdengar seperti vokal suara manusia
		var f0: float = f0_base * (1.0 + 0.04 * sin(progress * PI))
		var glottal: float = sin(TAU * f0 * t) + 0.5 * sin(TAU * f0 * 2.0 * t) + 0.25 * sin(TAU * f0 * 3.0 * t)
		var formant_sig: float = 0.55 * sin(TAU * f1 * t) + 0.30 * sin(TAU * f2 * t)
		sample_val += (glottal * 0.55 + formant_sig * 0.45) * env * 0.38
		out.append(sample_val)
