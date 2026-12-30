extends Node2D
static var da_vao_game = false
var man_hinh: CanvasLayer
var rac = []
var dang_quet = false
var xong = false
var giay = 0.0

func _ready():
	if not da_vao_game:
		tao_man_hinh()

func tao_man_hinh():
	man_hinh = CanvasLayer.new()
	man_hinh.layer = 10
	add_child(man_hinh)
	var nen = ColorRect.new()
	nen.color = Color("3b2618")
	nen.size = Vector2(1152, 648)
	man_hinh.add_child(nen)
	var chu = Label.new()
	chu.text = "NHÀ XƯA\nMùa hè năm ấy\n\nMũi tên: đi    E: làm việc    R: chơi lại\n\nBấm Enter để chơi"
	chu.size = Vector2(1152, 648)
	chu.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	chu.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	chu.add_theme_font_size_override("font_size", 36)
	man_hinh.add_child(chu)
	get_node("../NhanVat").set_physics_process(false)

func _unhandled_input(event):
	if event is InputEventKey and event.pressed and event.keycode == KEY_ENTER:
		if not da_vao_game:
			da_vao_game = true
			man_hinh.queue_free()
			get_node("../NhanVat").set_physics_process(true)

func _process(delta):
	var tv = get_node("../TV")
	var chu = get_node("../BangNhiemVu/Label")
	if tv.ket_thuc and not tv.dang_bat and not dang_quet and not xong:
		dang_quet = true
		rac = [Vector2(200, 180), Vector2(650, 280), Vector2(250, 380), Vector2(750, 550), Vector2(1050, 250)]
	if dang_quet:
		giay += delta
		var vi_tri = get_node("../NhanVat").position
		for r in rac.duplicate():
			if vi_tri.distance_to(r) < 35:
				rac.erase(r)
		chu.text = "Thoát nạn! Giờ quét nhà, còn %d cục rác" % rac.size()
		if rac.is_empty():
			dang_quet = false
			xong = true
			chu.text = "Nhà sạch bong! Mất %d giây. Bấm R" % int(giay)
	queue_redraw()

func _draw():
	for r in rac:
		draw_circle(r, 11, Color("8c8c8c"))
		draw_circle(r + Vector2(9, 6), 7, Color("6f6f6f"))
		draw_line(r + Vector2(-16, 8), r + Vector2(-4, -12), Color("4e7d32"), 4)
