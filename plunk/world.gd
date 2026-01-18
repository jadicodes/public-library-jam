extends Node2D


const PLUNKEE = preload("res://plunkee/plunkee.tscn")

@export var _max_drops: int = 5

var _current_plunkee: Node
var _current_drops: int = 0
var _points: int = 0
var _drop_points: int = 0

@onready var _plunker: Node2D = $Plunker
@onready var _plunkettes: Node = $Plunkettes
@onready var _current_score_label: Label = %CurrentScoreLabel
@onready var _overall_score_label: Label = %OverallScoreLabel
@onready var _drops_left_label: Label = %DropsLeftLabel
@onready var _replay_button: Button = %ReplayButton


func _ready() -> void:
	_replay_button.visible = false
	for plunkette in _plunkettes.get_children():
		plunkette.hit.connect(_on_plunkette_hit)

func _spawn_plunkee() -> void:
	if _current_plunkee or _current_drops >= _max_drops:
		return

	var _plunkee = PLUNKEE.instantiate()
	add_child(_plunkee)
	_plunkee.global_position = _plunker.global_position
	_current_plunkee = _plunkee
	
	_current_drops += 1
	_update_score_labels()


func _on_plunkette_hit(points: int) -> void:
	if not _current_plunkee:
		return

	_drop_points += points
	_update_score_labels()


func _on_plunket_multiplier_updated(multiplier: int) -> void:
	if not _current_plunkee:
		return

	_points += _drop_points * multiplier
	_drop_points = 0
	_current_plunkee.queue_free()
	_update_score_labels()
	
	if _current_drops >= _max_drops:
		_game_over()


func _update_score_labels() -> void:
	_current_score_label.text = str(_drop_points)
	_overall_score_label.text = str(_points)
	_drops_left_label.text = str(_max_drops - _current_drops)


func _game_over() -> void:
	_replay_button.visible = true


func _replay() -> void:
	get_tree().change_scene_to_file("res://world.tscn")
