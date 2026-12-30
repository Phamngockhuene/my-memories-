extends StaticBody2D

var dang_bat = false
var da_xong = false
var thoi_gian = 0.0
var me_dang_ve = false
var ket_thuc = false
@onready var chu = get_node("../BangNhiemVu/Label")

func _ready():
	$ColorRect.hide()
	chu.position = Vector2(40, 40)
	chu.add_theme_font_size_override("font_size", 28)
	chu.text = "Nhiệm vụ 1: Bật tivi (phím E)"

func bat_dau_me_ve():
	me_dang_ve = true
	thoi_gian = 6.0
	dang_bat = true
	$ColorRect.color = Color.SKY_BLUE

func _process(delta):
	queue_redraw()
	if me_dang_ve:
		thoi_gian -= delta
		chu.text = "Mẹ về! Tắt tivi lẹ: %d" % ceil(thoi_gian)
		if thoi_gian <= 0:
			me_dang_ve = false
			ket_thuc = true
			chu.text = "Bị mẹ la rồi! Bấm R chơi lại"

func _unhandled_input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_R:
			get_tree().reload_current_scene()
		elif event.keycode == KEY_E and not ket_thuc:
			var nhan_vat = get_node("../NhanVat")
			if position.distance_to(nhan_vat.position) < 100:
				dang_bat = not dang_bat
				$ColorRect.color = Color.SKY_BLUE if dang_bat else Color.BLACK
				if me_dang_ve:
					me_dang_ve = false
					ket_thuc = true
					chu.text = "Thoát nạn! Bấm R chơi lại"
				elif not da_xong:
					da_xong = true
					chu.text = "Nhiệm vụ 2: Cắm nồi cơm"

func _draw():
	draw_line(Vector2(0, -30), Vector2(-30, -55), Color.SILVER, 3)
	draw_line(Vector2(0, -30), Vector2(30, -55), Color.SILVER, 3)
	draw_rect(Rect2(-50, -30, 100, 60), Color("6b4a32"))
	draw_rect(Rect2(-43, -23, 66, 46), $ColorRect.color)
	draw_circle(Vector2(36, -12), 6, Color.SILVER)
	draw_circle(Vector2(36, 8), 6, Color.SILVER)
