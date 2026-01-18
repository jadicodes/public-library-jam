extends Node2D

signal multiplier_updated(multiplier)

@export var multiplier: int = 1


func _ready() -> void:
	$Label.text = str(multiplier) + "X"


func _on_area_2d_body_entered(body: Node2D) -> void:
	multiplier_updated.emit(multiplier)
