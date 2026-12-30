extends Node2D

const GO = Color("6b3f24")

func _ready():
	for con in get_children():
		if con.name.begins_with("Tuong"):
			con.get_node("ColorRect").color = Color("4f3322")
	var chu = $BangNhiemVu/Label
	chu.add_theme_color_override("font_outline_color", Color.BLACK)
	chu.add_theme_constant_override("outline_size", 6)
	chan(Rect2(20, 20, 1112, 90))
	chan(Rect2(20, 190, 75, 210))
	chan(Rect2(360, 440, 180, 90))
	chan(Rect2(890, 360, 242, 200))

func chan(o: Rect2):
	var vat = StaticBody2D.new()
	var khung = CollisionShape2D.new()
	var hinh = RectangleShape2D.new()
	hinh.size = o.size
	khung.shape = hinh
	vat.position = o.get_center()
	vat.add_child(khung)
	add_child(vat)

func _draw():
	# Gạch bông
	for x in range(20, 1132, 64):
		for y in range(110, 628, 64):
			var o = Rect2(x, y, 64, 64).intersection(Rect2(20, 110, 1112, 518))
			draw_rect(o, Color("e6d3ac"))
			draw_rect(o, Color("b59a6a"), false, 1)
			if o.size == Vector2(64, 64):
				var g = o.get_center()
				draw_colored_polygon(PackedVector2Array([g + Vector2(0, -20), g + Vector2(20, 0), g + Vector2(0, 20), g + Vector2(-20, 0)]), Color("a85a3c"))
				draw_circle(g, 8, Color("3f6b5a"))
	# Tường vôi
	draw_rect(Rect2(20, 20, 1112, 90), Color("7fb5a8"))
	# Cửa sổ
	draw_rect(Rect2(900, 30, 140, 70), GO)
	draw_rect(Rect2(908, 38, 124, 54), Color("bfe3f5"))
	for x in range(928, 1030, 20):
		draw_line(Vector2(x, 38), Vector2(x, 92), Color("333333"), 3)
	# Lịch bloc
	draw_rect(Rect2(740, 35, 50, 65), Color.WHITE)
	draw_rect(Rect2(740, 35, 50, 16), Color("c0392b"))
	draw_string(ThemeDB.fallback_font, Vector2(748, 85), "30", HORIZONTAL_ALIGNMENT_LEFT, -1, 30, Color("c0392b"))
	# Tủ búp phê
	draw_rect(Rect2(20, 190, 75, 210), GO)
	for y in [200, 265, 330]:
		draw_rect(Rect2(28, y, 59, 55), Color("a9cdd6"))
		draw_circle(Vector2(57, y + 35), 12, Color.WHITE)
	# Bàn ghế
	for x in [310, 550]:
		draw_rect(Rect2(x, 460, 40, 50), GO)
	draw_rect(Rect2(360, 440, 180, 90), Color("8a5430"))
	draw_circle(Vector2(420, 480), 18, Color("b03030"))
	for x in [465, 490, 515]:
		draw_circle(Vector2(x, 495), 9, Color.WHITE)
	# Phản trải chiếu
	draw_rect(Rect2(890, 360, 242, 200), GO)
	draw_rect(Rect2(902, 372, 220, 176), Color("d9b76a"))
	for y in range(384, 548, 14):
		draw_line(Vector2(902, y), Vector2(1122, y), Color("b8863b"), 2)
	draw_rect(Rect2(1060, 390, 45, 90), Color("c96f7a"))
