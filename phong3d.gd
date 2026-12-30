extends Node3D

var nguoi: CharacterBody3D
var cam: Camera3D
var chu: Label
var man_tv: MeshInstance3D
var den_com: MeshInstance3D
var canh_quat: Node3D
var buoc = 0
static var la_gai = false
static var bo_do = 0
var do_mac = []
var goc_ngang = 0.0
var goc_doc = 40.0
var xa = 10.0
var vat = []
var meo: Node3D
var mua: CPUParticles3D
var gio = 0.0
var cho = 2.0
var thoi_gian = 6.0
var me: Node3D
var om = false
var da_om = false

func _ready():
	var mt = WorldEnvironment.new()
	mt.environment = Environment.new()
	mt.environment.background_mode = Environment.BG_COLOR
	mt.environment.background_color = Color("2a1c14")
	mt.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	mt.environment.ambient_light_color = Color("fff0d8")
	mt.environment.ambient_light_energy = 0.5
	add_child(mt)
	var nang = DirectionalLight3D.new()
	nang.rotation_degrees = Vector3(-50, -35, 0)
	nang.shadow_enabled = true
	add_child(nang)

	# Gạch bông
	for x in range(-6, 6):
		for z in range(-4, 4):
			var mau = Color("e6d3ac") if (x + z) % 2 == 0 else Color("b5714f")
			hop(Vector3(x + 0.5, -0.1, z + 0.5), Vector3(0.98, 0.2, 0.98), mau)
	# Tường
	hop(Vector3(0, 1.5, -4.1), Vector3(12, 3, 0.2), Color("7fb5a8"), true)
	hop(Vector3(-6.1, 0.6, 0), Vector3(0.2, 1.2, 8), Color("6fa294"), true)
	hop(Vector3(6.1, 0.6, 0), Vector3(0.2, 1.2, 8), Color("6fa294"), true)
	hop(Vector3(0, 0.2, 4.1), Vector3(12, 0.4, 0.2), Color("4f3322"), true)
	# Cửa sổ song sắt
	hop(Vector3(3, 1.8, -3.98), Vector3(2, 1.2, 0.05), Color("bfe3f5"))
	for i in 7:
		hop(Vector3(2.1 + i * 0.3, 1.8, -3.92), Vector3(0.05, 1.2, 0.05), Color("333333"))
	# Tủ và tivi
	hop(Vector3(-1, 0.4, -3.4), Vector3(2, 0.8, 0.8), Color("6b3f24"), true)
	hop(Vector3(-1, 1.3, -3.5), Vector3(1.4, 1, 0.7), Color("8a6248"))
	man_tv = hop(Vector3(-1.15, 1.3, -3.13), Vector3(0.95, 0.75, 0.04), Color("111111"))
	# Bàn
	hop(Vector3(1, 0.6, 0.5), Vector3(2.2, 0.15, 1.1), Color("8a5430"))
	hop(Vector3(1, 0.3, 0.5), Vector3(1.8, 0.6, 0.7), Color("6b3f24"), true)
	# Phản trải chiếu
	hop(Vector3(4.6, 0.25, 2), Vector3(2.6, 0.5, 2.6), Color("6b3f24"), true)
	hop(Vector3(4.6, 0.52, 2), Vector3(2.4, 0.05, 2.4), Color("d9b76a"))
	# Nồi cơm
	tru(Vector3(-4.8, 0.3, 2.6), 0.4, 0.55, Color("eeeeee"))
	tru(Vector3(-4.8, 0.62, 2.6), 0.42, 0.1, Color("b03030"))
	cau(Vector3(-4.8, 0.72, 2.6), 0.1, Color("333333"))
	hop(Vector3(-4.8, 0.3, 2.6), Vector3(0.7, 0.6, 0.7), Color("eeeeee"), true).transparency = 1.0
	den_com = hop(Vector3(-4.8, 0.3, 3.01), Vector3(0.14, 0.14, 0.04), Color("551111"))
	# Ăng-ten và núm tivi
	for x in [-1, 1]:
		var cay = tru(Vector3(-1 + x * 0.3, 2.15, -3.5), 0.015, 0.9, Color("cccccc"))
		cay.rotation_degrees.z = -x * 40
	for y in [1.45, 1.15]:
		cau(Vector3(-0.45, y, -3.12), 0.08, Color("cccccc"))
	# Ghế
	for x in [-0.6, 2.6]:
		hop(Vector3(x, 0.45, 0.5), Vector3(0.6, 0.1, 0.6), Color("8a5430"), true)
		for dx in [-0.22, 0.22]:
			for dz in [-0.22, 0.22]:
				tru(Vector3(x + dx, 0.22, 0.5 + dz), 0.04, 0.45, Color("6b3f24"))
	# Ấm trà
	cau(Vector3(0.7, 0.86, 0.5), 0.18, Color("b03030"))
	for x in [1.2, 1.45, 1.7]:
		tru(Vector3(x, 0.73, 0.6), 0.08, 0.12, Color.WHITE)
	# Lịch bloc
	hop(Vector3(0.8, 1.9, -3.97), Vector3(0.5, 0.65, 0.04), Color.WHITE)
	hop(Vector3(0.8, 2.15, -3.94), Vector3(0.5, 0.16, 0.02), Color("c0392b"))
	var so = Label3D.new()
	var hom_nay = Time.get_date_dict_from_system()
	so.text = str(hom_nay.day)
	var thang = Label3D.new()
	thang.text = "Tháng %d" % hom_nay.month
	thang.font_size = 24
	thang.position = Vector3(0.8, 2.15, -3.91)
	add_child(thang)
	so.font_size = 96
	so.modulate = Color("c0392b")
	so.position = Vector3(0.8, 1.82, -3.93)
	add_child(so)
	# Quạt máy
	tru(Vector3(3, 0.05, -1.5), 0.35, 0.1, Color("3a7ca5"))
	tru(Vector3(3, 0.6, -1.5), 0.04, 1.1, Color("555555"))
	canh_quat = Node3D.new()
	canh_quat.position = Vector3(3, 1.25, -1.5)
	add_child(canh_quat)
	for i in 3:
		var goc = i * TAU / 3
		var canh = hop(Vector3(cos(goc), sin(goc), 0) * 0.22, Vector3(0.4, 0.16, 0.03), Color("3a7ca5"))
		canh.rotation.z = goc
		canh.reparent(canh_quat, false)
	cau(canh_quat.position, 0.1, Color.WHITE)

	# Em bé
	nguoi = CharacterBody3D.new()
	nguoi.motion_mode = CharacterBody3D.MOTION_MODE_FLOATING
	nguoi.position = Vector3(-2, 0, 1.5)
	add_child(nguoi)
	var khung = CollisionShape3D.new()
	var hinh = BoxShape3D.new()
	hinh.size = Vector3(0.5, 1.4, 0.4)
	khung.shape = hinh
	khung.position.y = 0.7
	nguoi.add_child(khung)
	mac_do()

	cam = Camera3D.new()
	cam.position = Vector3(0, 6.5, 8)
	cam.rotation_degrees = Vector3(-38, 0, 0)
	cam.fov = 60
	add_child(cam)

	var lop = CanvasLayer.new()
	add_child(lop)
	chu = Label.new()
	chu.position = Vector2(30, 20)
	chu.add_theme_font_size_override("font_size", 30)
	chu.add_theme_constant_override("outline_size", 8)
	chu.add_theme_color_override("font_outline_color", Color.BLACK)
	chu.text = "NHÀ XƯA\nMũi tên: đi   E: làm việc   R: chơi lại\n1: con trai   2: con gái   C: đổi đồ\nKéo chuột: xoay   Lăn chuột: gần/xa\nBấm Enter để chơi"
	lop.add_child(chu)

	# Con mèo
	meo = Node3D.new()
	add_child(meo)
	var cam_meo = Color("e08a3c")
	var phan = [hop(Vector3(0, 0.25, 0), Vector3(0.5, 0.22, 0.22), cam_meo), cau(Vector3(0.3, 0.4, 0), 0.15, cam_meo), hop(Vector3(-0.32, 0.42, 0), Vector3(0.06, 0.3, 0.06), cam_meo)]
	for z in [-0.07, 0.07]:
		phan.append(hop(Vector3(0.3, 0.55, z), Vector3(0.05, 0.1, 0.07), cam_meo))
		phan.append(hop(Vector3(-0.17, 0.08, z), Vector3(0.07, 0.16, 0.07), cam_meo))
		phan.append(hop(Vector3(0.17, 0.08, z), Vector3(0.07, 0.16, 0.07), cam_meo))
		phan.append(cau(Vector3(0.43, 0.43, z), 0.025, Color.BLACK))
	for m in phan:
		m.reparent(meo, false)

	# Mưa
	mua = CPUParticles3D.new()
	var giot = BoxMesh.new()
	giot.size = Vector3(0.02, 0.25, 0.02)
	var vl = StandardMaterial3D.new()
	vl.albedo_color = Color("9fc4ff")
	giot.material = vl
	mua.mesh = giot
	mua.amount = 400
	mua.lifetime = 0.6
	mua.position.y = 5
	mua.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	mua.emission_box_extents = Vector3(6, 0.1, 4)
	mua.direction = Vector3.DOWN
	mua.initial_velocity_min = 8.0
	mua.initial_velocity_max = 10.0
	mua.emitting = false
	add_child(mua)

func hop(vi_tri: Vector3, co: Vector3, mau: Color, can = false) -> MeshInstance3D:
	var khoi = MeshInstance3D.new()
	var luoi = BoxMesh.new()
	luoi.size = co
	var vl = StandardMaterial3D.new()
	vl.albedo_color = mau
	luoi.material = vl
	khoi.mesh = luoi
	khoi.position = vi_tri
	add_child(khoi)
	if can:
		var than = StaticBody3D.new()
		var khung = CollisionShape3D.new()
		var hinh = BoxShape3D.new()
		hinh.size = co
		khung.shape = hinh
		than.add_child(khung)
		khoi.add_child(than)
	return khoi

func tru(vi_tri: Vector3, r: float, cao: float, mau: Color) -> MeshInstance3D:
	var luoi = CylinderMesh.new()
	luoi.top_radius = r
	luoi.bottom_radius = r
	luoi.height = cao
	return dat(luoi, vi_tri, mau)

func cau(vi_tri: Vector3, r: float, mau: Color) -> MeshInstance3D:
	var luoi = SphereMesh.new()
	luoi.radius = r
	luoi.height = r * 2
	return dat(luoi, vi_tri, mau)

func dat(luoi: PrimitiveMesh, vi_tri: Vector3, mau: Color) -> MeshInstance3D:
	var khoi = MeshInstance3D.new()
	var vl = StandardMaterial3D.new()
	vl.albedo_color = mau
	luoi.material = vl
	khoi.mesh = luoi
	khoi.position = vi_tri
	add_child(khoi)
	return khoi

func _process(delta):
	canh_quat.rotate_z(delta * 12)

func mac_do():
	for m in do_mac:
		m.queue_free()
	do_mac = []
	# [áo, quần hoặc váy, giày dép]
	var bo = [["ffffff", "1f3a68", "222222"], ["f4a6b8", "f4a6b8", "3a7ca5"], ["2e9e6b", "3b5f8a", "eeeeee"], ["d62828", "f2c14e", "7a1f1f"]][bo_do]
	var ao = Color(bo[0])
	var quan = Color(bo[1])
	var da = Color("f1c27d")
	var toc = Color("2a1a10")
	for x in [-0.12, 0.12]:
		do_mac.append(tru(Vector3(x, 0.27, 0), 0.075, 0.46, da if la_gai or bo_do == 0 else quan))
		do_mac.append(hop(Vector3(x, 0.04, 0.04), Vector3(0.16, 0.08, 0.26), Color(bo[2])))
		do_mac.append(tru(Vector3(x * 2.4, 0.76, 0), 0.055, 0.42, da))
		do_mac.append(cau(Vector3(x * 2.3, 0.99, 0), 0.1, ao))
	if la_gai:
		var vay = tru(Vector3(0, 0.55, 0), 0.34, 0.3, quan)
		vay.mesh.top_radius = 0.2
		do_mac.append(vay)
	else:
		do_mac.append(tru(Vector3(0, 0.55, 0), 0.22, 0.22, quan))
	do_mac.append(tru(Vector3(0, 0.86, 0), 0.21, 0.42, ao))
	do_mac.append(cau(Vector3(0, 1.3, 0), 0.25, da))
	do_mac.append(cau(Vector3(0, 1.39, -0.05), 0.26, toc))
	for x in [-0.09, 0.09]:
		do_mac.append(cau(Vector3(x, 1.31, 0.23), 0.035, Color.BLACK))
		do_mac.append(cau(Vector3(x * 1.6, 1.23, 0.2), 0.035, Color("f08a8a")))
	if la_gai:
		for x in [-0.3, 0.3]:
			do_mac.append(cau(Vector3(x, 1.22, -0.06), 0.13, toc))
			do_mac.append(cau(Vector3(x * 0.85, 1.38, -0.02), 0.06, Color("e63946")))
	if bo_do == 0:
		do_mac.append(hop(Vector3(0, 0.98, 0.22), Vector3(0.22, 0.07, 0.03), Color("d62828")))
		do_mac.append(hop(Vector3(0, 0.89, 0.22), Vector3(0.07, 0.14, 0.03), Color("d62828")))
	elif bo_do == 1:
		for p in [Vector2(-0.1, 0.95), Vector2(0.1, 0.82), Vector2(-0.06, 0.72)]:
			do_mac.append(cau(Vector3(p.x, p.y, 0.19), 0.035, Color.WHITE))
	for m in do_mac:
		m.reparent(nguoi, false)

func me_ve(loi_noi: String):
	me = Node3D.new()
	me.position = Vector3(5, 0, 2.3)
	add_child(me)
	var da = Color("ffd9b3")
	var toc = Color("241209")
	var ao = Color("e75a7c")
	var phan = []
	for x in [-0.11, 0.11]:
		phan.append(tru(Vector3(x, 0.25, 0), 0.07, 0.5, da))
		phan.append(hop(Vector3(x, 0.04, 0.05), Vector3(0.14, 0.08, 0.26), Color("b0203a")))
		phan.append(tru(Vector3(x * 2.7, 1.1, 0), 0.055, 0.55, da))
		phan.append(cau(Vector3(x * 2.4, 1.36, 0), 0.11, ao))
		phan.append(cau(Vector3(x * 0.85, 1.76, 0.27), 0.04, Color.BLACK))
		phan.append(hop(Vector3(x * 0.85, 1.84, 0.27), Vector3(0.11, 0.02, 0.02), toc))
		phan.append(cau(Vector3(x * 1.5, 1.67, 0.23), 0.045, Color("ff9aa8")))
		phan.append(cau(Vector3(x * 2.6, 1.66, 0.04), 0.035, Color("ffd700")))
	var vay = tru(Vector3(0, 0.72, 0), 0.38, 0.6, Color("fff0f3"))
	vay.mesh.top_radius = 0.17
	phan.append(vay)
	phan.append(tru(Vector3(0, 1.22, 0), 0.19, 0.45, ao))
	phan.append(cau(Vector3(0, 1.74, 0), 0.29, da))
	phan.append(cau(Vector3(0, 1.85, -0.07), 0.31, toc))
	phan.append(tru(Vector3(0, 1.52, -0.18), 0.2, 0.6, toc))
	phan.append(hop(Vector3(0, 1.62, 0.28), Vector3(0.11, 0.035, 0.02), Color("d62848")))
	phan.append(cau(Vector3(0.25, 1.95, 0.12), 0.09, Color("ffffff")))
	phan.append(cau(Vector3(0.25, 1.95, 0.2), 0.04, Color("ffd700")))
	for m in phan:
		m.reparent(me, false)
	var noi = Label3D.new()
	noi.text = "Mẹ: " + loi_noi
	noi.font_size = 64
	noi.outline_size = 16
	noi.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	noi.no_depth_test = true
	noi.position = Vector3(-1, 2.6, 0)
	me.add_child(noi)

func om_me():
	da_om = true
	for z in [-0.2, 0.2]:
		var tay_con = tru(Vector3(z, 0.9, 0.3), 0.055, 0.5, Color("f1c27d"))
		tay_con.rotation_degrees.x = 90
		tay_con.reparent(nguoi, false)
		var tay_me = tru(Vector3(z * 1.4, 1.15, 0.3), 0.06, 0.6, Color("ffd9b3"))
		tay_me.rotation_degrees.x = 90
		tay_me.reparent(me, false)
	var tim = Label3D.new()
	tim.text = "♥  ♥  ♥"
	tim.font_size = 120
	tim.modulate = Color("ff4d6d")
	tim.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	tim.position = Vector3(0.25, 2.2, 2.3)
	add_child(tim)
	create_tween().tween_property(tim, "position:y", 3.0, 2.0)

func doi_mau(khoi: MeshInstance3D, mau: Color):
	khoi.mesh.material.albedo_color = mau

func gan(x: float, z: float) -> bool:
	return Vector2(nguoi.position.x, nguoi.position.z).distance_to(Vector2(x, z)) < 1.5

func _physics_process(delta):
	gio += delta
	var huong_cam = deg_to_rad(goc_ngang)
	var doc = deg_to_rad(goc_doc)
	cam.position = Vector3(sin(huong_cam) * cos(doc), sin(doc), cos(huong_cam) * cos(doc)) * xa
	cam.look_at(Vector3(0, 0.5, 0))
	meo.position = Vector3(sin(gio * 0.5) * 3.5, 0, 3.3)
	meo.rotation.y = 0.0 if cos(gio * 0.5) > 0 else PI
	if me:
		me.position = me.position.move_toward(Vector3(0, 0, 2.3), delta * 3)
	if om:
		if me.position.x < 0.05:
			var dich = Vector3(0.5, 0, 2.3)
			nguoi.position = nguoi.position.move_toward(dich, delta * 4)
			nguoi.rotation.y = -PI / 2
			me.rotation.y = PI / 2
			if not da_om and nguoi.position.distance_to(dich) < 0.05:
				om_me()
		return
	if buoc == 0:
		return
	var h = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var di = Vector3(h.x, 0, h.y).rotated(Vector3.UP, huong_cam)
	nguoi.velocity = di * 3.5
	if h != Vector2.ZERO:
		nguoi.rotation.y = atan2(di.x, di.z)
	nguoi.move_and_slide()
	for v in vat.duplicate():
		if gan(v.position.x, v.position.z):
			vat.erase(v)
			v.queue_free()
	if buoc == 3:
		thoi_gian -= delta
		chu.text = "Mẹ về! Tắt tivi lẹ: %d" % ceil(thoi_gian)
		if thoi_gian <= 0:
			buoc = 9
			chu.text = "Bị mẹ la rồi! Bấm R"
			me_ve("Lại coi tivi hả? Học bài chưa?")
	elif buoc == 4:
		chu.text = "Thoát nạn! Quét nhà, còn %d cục rác" % vat.size()
		if vat.is_empty():
			buoc = 5
	elif buoc == 5:
		cho -= delta
		chu.text = "Nhà sạch rồi!"
		if cho <= 0:
			bat_dau_mua()
	elif buoc == 6:
		thoi_gian -= delta
		chu.text = "Mưa rồi! Hốt đồ: còn %d, %d giây" % [vat.size(), ceil(thoi_gian)]
		if vat.is_empty():
			buoc = 9
			mua.emitting = false
			chu.text = "Làm xong hết rồi! Bấm R"
			me_ve("Con giỏi quá! Mai mẹ mua kem cho nha")
			om = true
		elif thoi_gian <= 0:
			buoc = 9
			chu.text = "Đồ ướt hết rồi! Bấm R"
			me_ve("Trời ơi, đồ ướt hết trơn rồi con!")

func bat_dau_quet():
	buoc = 4
	for p in [Vector2(-3, -1.5), Vector2(3.5, 0), Vector2(-2.5, 3), Vector2(2, 2.5), Vector2(-4.8, 0)]:
		vat.append(cau(Vector3(p.x, 0.1, p.y), 0.15, Color("777777")))

func bat_dau_mua():
	buoc = 6
	thoi_gian = 14.0
	mua.emitting = true
	for x in [-4.5, -3.0, 2.0, 4.5]:
		vat.append(hop(Vector3(x, 1.0, -2.5), Vector3(0.6, 0.7, 0.08), Color("d64550")))

func _unhandled_input(event):
	if event is InputEventMouseMotion and event.button_mask & MOUSE_BUTTON_MASK_LEFT:
		goc_ngang = clamp(goc_ngang - event.relative.x * 0.4, -90.0, 90.0)
		goc_doc = clamp(goc_doc + event.relative.y * 0.3, 20.0, 75.0)
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			xa = max(5.0, xa - 0.6)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			xa = min(14.0, xa + 0.6)
	if not (event is InputEventKey and event.pressed and not event.echo):
		return
	if event.keycode == KEY_R:
		get_tree().reload_current_scene()
	if buoc == 0:
		if event.keycode == KEY_1:
			la_gai = false
			mac_do()
		elif event.keycode == KEY_2:
			la_gai = true
			mac_do()
		elif event.keycode == KEY_C:
			bo_do = (bo_do + 1) % 4
			mac_do()
	if event.keycode == KEY_ENTER and buoc == 0:
		buoc = 1
		chu.text = "Bật tivi (phím E)"
	if event.keycode != KEY_E:
		return
	if buoc == 1 and gan(-1, -3):
		buoc = 2
		doi_mau(man_tv, Color.SKY_BLUE)
		chu.text = "Cắm nồi cơm"
	elif buoc == 2 and gan(-4.8, 2.6):
		buoc = 3
		doi_mau(den_com, Color.ORANGE)
	elif buoc == 3 and gan(-1, -3):
		doi_mau(man_tv, Color("111111"))
		bat_dau_quet()
