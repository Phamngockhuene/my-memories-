extends StaticBody2D

var da_cam = false

func _ready():
	$ColorRect.hide()

func _process(_delta):
	queue_redraw()

func _unhandled_input(event):
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_E:
		var nhan_vat = get_node("../NhanVat")
		var tv = get_node("../TV")
		if tv.da_xong and not da_cam and position.distance_to(nhan_vat.position) < 100:
			da_cam = true
			tv.bat_dau_me_ve()

func _draw():
	draw_circle(Vector2(0, 4), 25, Color("e8e8e8"))
	draw_rect(Rect2(-27, -12, 54, 8), Color("b03030"))
	draw_circle(Vector2(0, -16), 6, Color("333333"))
	draw_rect(Rect2(-10, 8, 20, 12), Color("333333"))
	var den = Color.ORANGE if da_cam else Color.DARK_RED
	draw_circle(Vector2(0, 14), 3, den)
