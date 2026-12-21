extends "res://scripts/ui/ui_builder.gd"

# Semua gambar latar HUD: background, panel kaca, bar HP, mic meter, karakter, efek serangan.
# Dipanggil dari _draw() di main.gd. Digambar DI BAWAH label & tombol (node anak).

func _draw_scene() -> void:
	if sb_hud == null:
		return
	var t: float = Time.get_ticks_msec() / 1000.0
	_draw_backdrop(t)
	_draw_panels(t)
	_draw_hp_bars()
	_draw_mic_meter()
	_draw_characters(t)
	_draw_attack_beam()
	_draw_impact_fx()

func _update_hp_trails(delta: float) -> void:
	if trail_player_hp < player_hp:
		trail_player_hp = player_hp
	else:
		trail_player_hp = move_toward(trail_player_hp, player_hp, delta * 40.0)
	if trail_enemy_hp < enemy_hp:
		trail_enemy_hp = enemy_hp
	else:
		trail_enemy_hp = move_toward(trail_enemy_hp, enemy_hp, delta * 40.0)

# ============================================================ LATAR
func _draw_backdrop(t: float) -> void:
	# Latar gradien minimalis: tidak memuat ilustrasi monster atau karakter.
	var full: Rect2 = Rect2(Vector2.ZERO, SCREEN)
	draw_rect(full, Color("#091426"))
	draw_polygon(
		PackedVector2Array([Vector2(0, 0), Vector2(SCREEN.x, 0), Vector2(SCREEN.x, 360), Vector2(0, 360)]),
		PackedColorArray([Color("#102746"), Color("#102746"), Color("#0b1b31"), Color("#0b1b31")])
	)
	draw_polygon(
		PackedVector2Array([Vector2(0, 360), Vector2(SCREEN.x, 360), Vector2(SCREEN.x, SCREEN.y), Vector2(0, SCREEN.y)]),
		PackedColorArray([Color("#0b1b31"), Color("#0b1b31"), Color("#07111f"), Color("#07111f")])
	)
	# Garis pemisah lembut untuk memberi struktur pada area permainan.
	draw_line(Vector2(300, 108), Vector2(980, 108), Color(C_CYAN, 0.16), 1.0)
	if hurt_flash > 0.0:
		draw_rect(full, Color(1.0, 0.1, 0.15, hurt_flash * 0.10))

func _draw_cover(tex: Texture2D, rect: Rect2) -> void:
	var tw: float = float(tex.get_width())
	var th: float = float(tex.get_height())
	var src: Rect2 = Rect2(0, 0, tw, th)
	var tex_aspect: float = tw / th
	var rect_aspect: float = rect.size.x / rect.size.y
	if tex_aspect > rect_aspect:
		var w: float = th * rect_aspect
		src = Rect2((tw - w) * 0.5, 0, w, th)
	else:
		var h: float = tw / rect_aspect
		src = Rect2(0, (th - h) * 0.5, tw, h)
	draw_texture_rect_region(tex, rect, src)

# ============================================================ PANEL
func _draw_panels(t: float) -> void:
	draw_style_box(sb_hud, R_PLAYER_HUD)
	draw_style_box(sb_hud, R_CENTER_HUD)
	draw_style_box(sb_hud, R_ENEMY_HUD)

	# Kartu karakter (border berkedip merah saat kena / emas saat menyerang)
	sb_hero_card.border_color = Color(C_CYAN, 0.55).lerp(Color(C_RED, 0.95), clampf(hurt_flash, 0.0, 1.0))
	sb_enemy_card.border_color = Color(C_RED, 0.55).lerp(Color(C_GOLD, 0.95), clampf(flash, 0.0, 1.0))
	draw_style_box(sb_hero_card, R_HERO_CARD)
	draw_style_box(sb_enemy_card, R_ENEMY_CARD)

	# Kartu kalimat perintah: hijau = contoh suara, emas = merekam, biru = siaga
	var accent: Color = C_CYAN
	var active: bool = false
	if is_playing_example:
		accent = C_GREEN
		active = true
	elif is_recording_voice:
		accent = C_GOLD
		active = true
	var pulse: float = 0.0
	if active:
		pulse = 0.5 + 0.5 * sin(t * 6.0)
	sb_target.border_color = Color(accent, 0.50 + 0.45 * pulse)
	sb_target.shadow_color = Color(accent, 0.12 + 0.20 * pulse)
	draw_style_box(sb_target, R_TARGET)

	sb_guide.bg_color = guide_bg_color
	sb_guide.border_color = Color(accent, 0.55) if is_playing_example else Color(1, 1, 1, 0.12)
	draw_style_box(sb_guide, R_GUIDE)

	draw_style_box(sb_pill, R_SPOKEN)
	draw_style_box(sb_hud, R_INPUT)
	draw_style_box(sb_hud, R_BOTTOM)

	# Halo merah berdenyut di sekitar tombol rekam
	if is_recording_voice:
		sb_halo.border_color = Color(C_RED, 0.45 + 0.50 * (0.5 + 0.5 * sin(t * 7.0)))
		draw_style_box(sb_halo, R_PTT.grow(4.0))

# ============================================================ BAR HP
func _draw_hp_bars() -> void:
	var p_ratio: float = player_hp / maxf(player_max_hp, 1.0)
	var e_ratio: float = enemy_hp / maxf(enemy_max_hp, 1.0)
	var p_color: Color = C_GREEN
	if p_ratio <= 0.25:
		p_color = C_RED
	elif p_ratio <= 0.5:
		p_color = C_GOLD
	_draw_hp_bar(R_BAR_PLAYER, p_ratio, trail_player_hp / maxf(player_max_hp, 1.0), p_color, false)
	_draw_hp_bar(R_BAR_ENEMY, e_ratio, trail_enemy_hp / maxf(enemy_max_hp, 1.0), C_RED, true)

func _draw_hp_bar(rect: Rect2, ratio: float, trail_ratio: float, color: Color, mirrored: bool) -> void:
	draw_style_box(sb_bar_bg, rect)
	var inner: Rect2 = rect.grow(-2.0)
	var r: float = clampf(ratio, 0.0, 1.0)
	var tr: float = clampf(trail_ratio, 0.0, 1.0)
	if tr > r:
		sb_bar_fill.bg_color = Color(1, 1, 1, 0.55)
		draw_style_box(sb_bar_fill, _bar_part(inner, tr, mirrored))
	if r > 0.0:
		sb_bar_fill.bg_color = color
		var fill: Rect2 = _bar_part(inner, r, mirrored)
		draw_style_box(sb_bar_fill, fill)
		if fill.size.x >= 10.0:
			draw_style_box(sb_bar_shine, Rect2(fill.position.x + 2.0, fill.position.y + 1.0, fill.size.x - 4.0, inner.size.y * 0.35))

func _bar_part(inner: Rect2, ratio: float, mirrored: bool) -> Rect2:
	var w: float = minf(maxf(inner.size.x * ratio, 8.0), inner.size.x)
	var x: float = inner.position.x
	if mirrored:
		x = inner.end.x - w
	return Rect2(x, inner.position.y, w, inner.size.y)

# ============================================================ MIC METER
func _draw_mic_meter() -> void:
	var segs: int = 24
	var gap: float = 2.4
	var seg_w: float = (R_MIC.size.x - gap * float(segs - 1)) / float(segs)
	var lit: float = clampf(mic_level, 0.0, 1.0) * float(segs)
	for i in range(segs):
		var k: float = float(i) / float(segs - 1)
		var col: Color = C_CYAN.lerp(C_GREEN, clampf(k * 2.0, 0.0, 1.0))
		if k > 0.6:
			col = C_GREEN.lerp(C_GOLD, clampf((k - 0.6) / 0.2, 0.0, 1.0))
		if k > 0.8:
			col = C_GOLD.lerp(C_RED, clampf((k - 0.8) / 0.2, 0.0, 1.0))
		if float(i) < lit:
			draw_rect(Rect2(R_MIC.position.x + float(i) * (seg_w + gap), R_MIC.position.y, seg_w, R_MIC.size.y), col)
		else:
			draw_rect(Rect2(R_MIC.position.x + float(i) * (seg_w + gap), R_MIC.position.y, seg_w, R_MIC.size.y), Color(1, 1, 1, 0.08))
	# Penanda ambang serangan
	var tx: float = R_MIC.position.x + clampf(attack_threshold, 0.0, 1.0) * R_MIC.size.x
	draw_rect(Rect2(tx - 1.0, R_MIC.position.y - 3.0, 2.0, R_MIC.size.y + 6.0), C_GOLD)
	draw_colored_polygon(PackedVector2Array([Vector2(tx - 4.0, R_MIC.position.y - 7.0), Vector2(tx + 4.0, R_MIC.position.y - 7.0), Vector2(tx, R_MIC.position.y - 2.0)]), C_GOLD)

# ============================================================ KARAKTER
func _draw_characters(t: float) -> void:
	# Tampilkan hero saja; sprite monster tetap disembunyikan.
	var font: Font = get_theme_default_font()
	var bob: float = sin(t * 2.2) * 3.0
	if player_texture:
		var region: Rect2 = Rect2(11, 11, minf(92.0, float(player_texture.get_width()) - 14.0), minf(102.0, float(player_texture.get_height()) - 14.0))
		var dst: Rect2 = _fit_rect(region.size, Rect2(32, 124, 236, 176))
		dst.position.x += flash * 22.0
		var hero_mod: Color = Color(1, 1, 1, 1)
		if hurt_flash > 0.0:
			hero_mod = Color(1, 1, 1, 1).lerp(Color(1.0, 0.45, 0.45), clampf(hurt_flash, 0.0, 1.0))
		if game_over and not victory:
			hero_mod = Color(0.55, 0.55, 0.65, 0.75)
		_draw_ground_shadow(Vector2(R_HERO_CARD.get_center().x, dst.end.y + 2.0), dst.size.x * 0.42)
		dst.position.y += bob
		draw_texture_rect_region(player_texture, dst, region, hero_mod)
	draw_string(font, Vector2(38, 336), "SERANGAN TEPAT: %d" % attacks, HORIZONTAL_ALIGNMENT_LEFT, 236.0, 12, C_MUTED)

func _fit_rect(src_size: Vector2, area: Rect2) -> Rect2:
	var s: float = minf(area.size.x / src_size.x, area.size.y / src_size.y)
	var sz: Vector2 = src_size * s
	return Rect2(area.position + (area.size - sz) * 0.5, sz)

func _draw_ground_shadow(center: Vector2, radius: float) -> void:
	draw_set_transform(center, 0.0, Vector2(1.0, 0.22))
	draw_circle(Vector2.ZERO, radius, Color(0, 0, 0, 0.38))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

# ============================================================ EFEK SERANGAN
func _draw_attack_beam() -> void:
	if flash <= 0.0:
		return
	var from_p: Vector2 = Vector2(R_HERO_CARD.end.x - 20.0, 222.0)
	var to_p: Vector2 = Vector2(R_ENEMY_CARD.position.x + 40.0, 222.0)
	for k in range(3):
		var w: float = 18.0 - float(k) * 6.0
		var a: float = flash * (0.10 + float(k) * 0.16)
		var col: Color = Color(0.45, 0.90, 1.0, a).lerp(Color(1, 1, 1, a), float(k) * 0.4)
		draw_line(from_p, to_p, col, w, true)
	# Gelombang suara dari tangan hero
	for k in range(3):
		var r: float = 18.0 + (1.0 - flash) * 90.0 + float(k) * 22.0
		draw_arc(from_p, r, -0.75, 0.75, 24, Color(0.55, 0.92, 1.0, flash * (0.65 - float(k) * 0.18)), 3.0, true)

func _draw_impact_fx() -> void:
	if flash > 0.0:
		var c: Vector2 = Vector2(R_ENEMY_CARD.get_center().x, 195.0)
		var r: float = 20.0 + (1.0 - flash) * 70.0
		draw_arc(c, r, 0.0, TAU, 40, Color(1.0, 0.85, 0.5, flash), 4.0, true)
		for i in range(8):
			var ang: float = float(i) * TAU / 8.0 + 0.4
			var d: Vector2 = Vector2(cos(ang), sin(ang))
			draw_line(c + d * (r * 0.6), c + d * (r * 1.15), Color(1.0, 0.95, 0.7, flash), 2.0, true)
		draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.6, 0.9, 1.0, flash * 0.08))
