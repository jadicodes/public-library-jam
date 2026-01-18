extends Node2D

signal plunked

const SPEED = 5.0
const JUMP_VELOCITY = -400.0


func _process(_delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		position.x += direction * SPEED
	if Input.is_action_just_pressed("drop"):
		plunked.emit()
