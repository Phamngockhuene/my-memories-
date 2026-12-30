extends Node2D

var t = 0.0

func _process(delta):
	t += delta
	queue_redraw()

func _draw():
	ve_quat(Vector2(800, 220))
	ve_meo(Vector2(500 + sin(t * 0.5) * 250, 585), 1 if cos(t * 0.5) > 0 else -1)

func ve_quat(p: Vector2):
	draw_rect(Rect2(p.x - 4, p.y, 8, 60), Color("555555"))
	draw_rect(Rect2(p.x - 24, p.y + 58, 48, 10), Color("3a7ca5"))
	draw_circle(p, 34, Color(1, 1, 1, 0.35))
	for i in 3:
		var goc = t * 14 + i * TAU / 3
		draw_line(p, p + Vector2.from_angle(goc) * 28, Color("3a7ca5"), 11)
	draw_arc(p, 34, 0, TAU, 32, Color("777777"), 3)
	draw_circle(p, 7, Color.WHITE)

func ve_meo(p: Vector2, h: int):
	var mau = Color("e08a3c")
	draw_line(p + Vector2(-18 * h, 0), p + Vector2(-32 * h, -18 + sin(t * 5) * 4), mau, 5)
	for x in [-14, -6, 6, 14]:
		draw_rect(Rect2(p.x + x - 2, p.y + 6, 4, 10 + sin(t * 8 + x) * 2), mau)
	draw_rect(Rect2(p.x - 18, p.y - 6, 36, 16), mau)
	var dau = p + Vector2(20 * h, -8)
	draw_circle(dau, 11, mau)
	for x in [-7, 7]:
		draw_colored_polygon(PackedVector2Array([dau + Vector2(x - 4, -7), dau + Vector2(x, -18), dau + Vector2(x + 4, -7)]), mau)
	draw_circle(dau + Vector2(4 * h, -2), 2, Color.BLACK)
