extends StaticBody2D

signal hit(points: int)

enum Colors {
	WHITE,
	RED,
	GREEN,
	PURPLE,
}

@export var _color: Colors

var _points := 100

@onready var _sprite: Sprite2D = %Sprite2D


func _ready() -> void:
	match _color:
		Colors.RED:
			_points = 300
			_sprite.modulate = Color.RED
		Colors.GREEN:
			_points = 500
			_sprite.modulate = Color.GREEN
		Colors.PURPLE:
			_points = 1000
			_sprite.modulate = Color.PURPLE


func _on_area_2d_body_entered(_body: Node2D) -> void:
	hit.emit(_points)
