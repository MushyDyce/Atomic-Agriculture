extends Node2D

@export var dialed = 1

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("dial_right") and dialed < 12:
		dialed += 1
		$Dial.rotation_degrees += 13
		$tick.play()
	if Input.is_action_just_pressed("dial_left") and dialed > 1:
		dialed -= 1
		$Dial.rotation_degrees -= 13
		$tick.play()
