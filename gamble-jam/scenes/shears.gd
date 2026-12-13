extends CharacterBody2D

var wait = 0
var rotatex = 0
var rotatey = 0
var valx = 0
var valy = 0

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("tomato_shoot") and wait == 0:
		wait = 1
		valx = get_local_mouse_position().x
		valy = get_local_mouse_position().y
		rotatex = valx / sqrt(valx**2 + valy**2)
		rotatey = valy / sqrt(valx**2 + valy**2)
		velocity.x = 1250 * rotatex
		velocity.y = 1250 * rotatey
		await get_tree().create_timer(1.05).timeout
		velocity.x = 0
		velocity.y = 0
		position.x = 12
		position.y = 426
		wait = 0
	move_and_slide()

func _process(delta: float) -> void:
	if wait == 0:
		$Shears.look_at(get_global_mouse_position())
