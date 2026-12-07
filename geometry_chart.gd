extends Control
## An illustrated layout assembled entirely from Godot's 2D primitives.

const WATER := Color("#347b84")
const PAPER := Color("#e9e0bc")
const LAND := Color("#76967a")
const INK := Color("#204c4d")
const GOLD := Color("#ffd58a")


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), PAPER)
	draw_colored_polygon(PackedVector2Array([
		Vector2(0, 0), Vector2(187, 0), Vector2(119, 112),
		Vector2(125, 194), Vector2(79, 315), Vector2(0, 315),
	]), LAND)
	draw_colored_polygon(PackedVector2Array([
		Vector2(187, 0), Vector2(276, 0), Vector2(216, 108),
		Vector2(219, 197), Vector2(173, 315), Vector2(79, 315),
		Vector2(125, 194), Vector2(119, 112),
	]), WATER)
	draw_polyline(PackedVector2Array([
		Vector2(243, 0), Vector2(169, 114), Vector2(173, 192), Vector2(125, 315),
	]), Color("#70aaa7"), 3.0, true)
	draw_rect(Rect2(58, 146, 68, 13), INK)
	draw_rect(Rect2(219, 167, 57, 13), INK)
	draw_dashed_line(Vector2(123, 153), Vector2(225, 173), GOLD, 4.0, 8.0, true)
	draw_colored_polygon(PackedVector2Array([
		Vector2(156, 183), Vector2(200, 183), Vector2(187, 196), Vector2(166, 196),
	]), INK)
	draw_line(Vector2(176, 183), Vector2(176, 151), INK, 3.0, true)
	draw_colored_polygon(PackedVector2Array([
		Vector2(178, 154), Vector2(197, 178), Vector2(178, 178),
	]), GOLD)
	draw_circle(Vector2(72, 146), 9, GOLD, true, -1.0, true)
	draw_circle(Vector2(258, 167), 9, GOLD, true, -1.0, true)
	draw_string(ThemeDB.fallback_font, Vector2(20, 245), "QUAY", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, INK)
	draw_string(ThemeDB.fallback_font, Vector2(234, 105), "ALDER BANK", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, INK)
	draw_rect(Rect2(Vector2.ZERO, size), INK, false, 3)
