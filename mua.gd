extends Node2D

var cho = 2.0
var con_lai = 12.0
var dang_mua = false
var het = false
var do_phoi = []

func _process(delta):
	var quet = get_node("../ThemTinhNang")
	var chu = get_node("../BangNhiemVu/Label")
	if quet.xong and not dang_mua and not het:
		cho -= delta
		if cho <= 0:
			dang_mua = true
			do_phoi = [Vector2(150, 160), Vector2(300, 160), Vector2(720, 160), Vector2(850, 160)]
	if dang_mua:
		con_lai -= delta
		var vi_tri = get_node("../NhanVat").position
		for d in do_phoi.duplicate():
			if vi_tri.distance_to(d) < 45:
				do_phoi.erase(d)
		chu.text = "Mưa rồi! Hốt đồ: còn %d, %d giây" % [do_phoi.size(), ceil(con_lai)]
		if do_phoi.is_empty():
			dang_mua = false
			het = true
			chu.text = "Đồ khô nguyên! Giỏi quá. Bấm R"
		elif con_lai <= 0:
			dang_mua = false
			het = true
			chu.text = "Đồ ướt hết rồi! Bấm R"
	queue_redraw()

func _draw():
	for d in do_phoi:
		draw_line(d + Vector2(-35, -18), d + Vector2(35, -18), Color.BLACK, 2)
		draw_rect(Rect2(d.x - 16, d.y - 18, 32, 34), Color("d64550"))
		draw_rect(Rect2(d.x - 26, d.y - 18, 10, 14), Color("d64550"))
		draw_rect(Rect2(d.x + 16, d.y - 18, 10, 14), Color("d64550"))
	if dang_mua:
		for i in 150:
			var p = Vector2(randf_range(20, 1132), randf_range(20, 620))
			draw_line(p, p + Vector2(-4, 14), Color(0.6, 0.75, 1, 0.6), 2)
