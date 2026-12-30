extends CharacterBody2D

const TOC_DO = 200.0
var buoc = 0.0

func _ready():
	$ColorRect.hide()
	z_index = 1

func _physics_process(delta):
	var huong = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = huong * TOC_DO
	move_and_slide()
	buoc = buoc + delta * 12 if huong != Vector2.ZERO else 0.0
	queue_redraw()

func _draw():
	var da = Color("f1c27d")
	var nhip = sin(buoc) * 4
	draw_rect(Rect2(-9, 12, 7, 14 + nhip), da)
	draw_rect(Rect2(2, 12, 7, 14 - nhip), da)
	draw_rect(Rect2(-11, 6, 22, 10), Color("2b4c7e"))
	draw_rect(Rect2(-11, -10, 22, 17), Color.WHITE)
	draw_rect(Rect2(-17, -9, 6, 15), da)
	draw_rect(Rect2(11, -9, 6, 15), da)
	draw_circle(Vector2(0, -20), 12, Color("2a1a10"))
	draw_circle(Vector2(0, -17), 10, da)
	draw_circle(Vector2(-4, -18), 1.5, Color.BLACK)
	draw_circle(Vector2(4, -18), 1.5, Color.BLACK)
