extends "res://scripts/audio/audio_setup.gd"

# Tema visual: palet warna, tata letak (posisi semua panel), dan pabrik StyleBox.
# Ubah warna / posisi di sini untuk mengatur tampilan seluruh game.

# ---------------------------------------------------------------- Palet
const SCREEN := Vector2(1280, 720)
const C_CYAN := Color(0.35, 0.78, 1.0)
const C_GOLD := Color(1.0, 0.82, 0.40)
const C_GREEN := Color(0.43, 1.0, 0.69)
const C_RED := Color(1.0, 0.42, 0.51)
const C_PURPLE := Color(0.72, 0.58, 1.0)
const C_TEXT := Color(0.92, 0.96, 1.0)
const C_MUTED := Color(0.62, 0.72, 0.82)

# ---------------------------------------------------------------- Tata letak
const R_PLAYER_HUD := Rect2(20, 12, 390, 84)
const R_CENTER_HUD := Rect2(424, 12, 432, 84)
const R_ENEMY_HUD := Rect2(870, 12, 390, 84)
const R_BAR_PLAYER := Rect2(38, 66, 354, 14)
const R_BAR_ENEMY := Rect2(888, 66, 354, 14)
const R_MIC := Rect2(500, 71, 214, 10)

const R_HERO_CARD := Rect2(20, 112, 260, 236)
const R_ENEMY_CARD := Rect2(1000, 112, 260, 236)
const R_TARGET := Rect2(300, 112, 680, 236)
const R_GUIDE := Rect2(316, 292, 648, 44)
const R_SPOKEN := Rect2(300, 356, 680, 42)
const R_INPUT := Rect2(300, 452, 680, 96)
const R_BOTTOM := Rect2(20, 622, 1240, 70)
const R_PTT := Rect2(540, 631, 230, 52)

# ---------------------------------------------------------------- StyleBox bersama
var sb_hud: StyleBoxFlat
var sb_target: StyleBoxFlat
var sb_guide: StyleBoxFlat
var sb_pill: StyleBoxFlat
var sb_hero_card: StyleBoxFlat
var sb_enemy_card: StyleBoxFlat
var sb_bar_bg: StyleBoxFlat
var sb_bar_fill: StyleBoxFlat
var sb_bar_shine: StyleBoxFlat
var sb_halo: StyleBoxFlat

func _build_styles() -> void:
	sb_hud = _box(Color(0.04, 0.06, 0.12, 0.80), Color(0.40, 0.65, 1.0, 0.28), 14, 1, 10, Color(0, 0, 0, 0.35))
	sb_target = _box(Color(0.05, 0.08, 0.16, 0.92), C_CYAN, 18, 2, 18, Color(C_CYAN, 0.15))
	sb_guide = _box(Color(0.06, 0.18, 0.29, 0.95), Color(1, 1, 1, 0.12), 10, 1)
	sb_pill = _box(Color(0.03, 0.06, 0.11, 0.78), Color(1, 1, 1, 0.10), 14, 1)
	sb_hero_card = _box(Color(0.0, 0.08, 0.18, 0.97), Color(C_CYAN, 0.55), 16, 2, 10, Color(0, 0, 0, 0.35))
	sb_enemy_card = _box(Color(0.0, 0.08, 0.18, 0.97), Color(C_RED, 0.55), 16, 2, 10, Color(0, 0, 0, 0.35))
	sb_bar_bg = _box(Color(0, 0, 0, 0.55), Color(1, 1, 1, 0.12), 7, 1)
	sb_bar_fill = _box(Color.WHITE, Color(0, 0, 0, 0), 5, 0)
	sb_bar_shine = _box(Color(1, 1, 1, 0.16), Color(0, 0, 0, 0), 3, 0)
	sb_halo = _box(Color(0, 0, 0, 0), C_RED, 14, 2, 14, Color(C_RED, 0.30))

func _box(bg: Color, border: Color, radius: int, border_w: int = 1, shadow: int = 0, shadow_col: Color = Color(0, 0, 0, 0.35)) -> StyleBoxFlat:
	var s: StyleBoxFlat = StyleBoxFlat.new()
	s.bg_color = bg
	s.border_color = border
	s.set_border_width_all(border_w)
	s.set_corner_radius_all(radius)
	if shadow > 0:
		s.shadow_size = shadow
		s.shadow_color = shadow_col
		s.shadow_offset = Vector2(0, 3)
	return s

func _style_button(b: Button, accent: Color, font_size: int = 12) -> void:
	var normal: StyleBoxFlat = _box(Color(accent.darkened(0.78), 0.94), Color(accent, 0.55), 10, 1, 6, Color(0, 0, 0, 0.30))
	var hover: StyleBoxFlat = _box(Color(accent.darkened(0.55), 0.98), Color(accent.lightened(0.2), 0.95), 10, 2, 8, Color(accent, 0.28))
	var pressed: StyleBoxFlat = _box(Color(accent.darkened(0.82), 1.0), accent, 10, 2)
	var disabled: StyleBoxFlat = _box(Color(0.10, 0.12, 0.16, 0.70), Color(0.30, 0.33, 0.40, 0.45), 10, 1)
	normal.set_content_margin_all(6.0)
	hover.set_content_margin_all(6.0)
	pressed.set_content_margin_all(6.0)
	disabled.set_content_margin_all(6.0)
	b.add_theme_stylebox_override("normal", normal)
	b.add_theme_stylebox_override("hover", hover)
	b.add_theme_stylebox_override("pressed", pressed)
	b.add_theme_stylebox_override("disabled", disabled)
	b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	b.add_theme_color_override("font_color", C_TEXT)
	b.add_theme_color_override("font_hover_color", Color.WHITE)
	b.add_theme_color_override("font_pressed_color", Color.WHITE)
	b.add_theme_color_override("font_focus_color", C_TEXT)
	b.add_theme_color_override("font_disabled_color", Color(0.48, 0.54, 0.62))
	b.add_theme_font_size_override("font_size", font_size)
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

func _style_edit(e: LineEdit, font_size: int = 12) -> void:
	var normal: StyleBoxFlat = _box(Color(0.02, 0.04, 0.09, 0.95), Color(C_CYAN, 0.30), 8, 1)
	var focus: StyleBoxFlat = _box(Color(0.03, 0.06, 0.12, 1.0), Color(C_CYAN, 0.95), 8, 2)
	normal.content_margin_left = 10.0
	normal.content_margin_right = 10.0
	normal.content_margin_top = 2.0
	normal.content_margin_bottom = 2.0
	focus.content_margin_left = 10.0
	focus.content_margin_right = 10.0
	focus.content_margin_top = 2.0
	focus.content_margin_bottom = 2.0
	e.add_theme_stylebox_override("normal", normal)
	e.add_theme_stylebox_override("focus", focus)
	e.add_theme_stylebox_override("read_only", normal)
	e.add_theme_color_override("font_color", C_TEXT)
	e.add_theme_color_override("font_placeholder_color", Color(0.50, 0.60, 0.70, 0.85))
	e.add_theme_color_override("caret_color", C_GOLD)
	e.add_theme_color_override("selection_color", Color(C_CYAN, 0.35))
	e.add_theme_font_size_override("font_size", font_size)
