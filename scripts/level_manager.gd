class_name Levels
extends Node

var levels: Array[String] = []
var current_level: String
var current_index: int = 0

func _ready() -> void:
	_add_levels()
	if !current_level:
		current_level = levels[current_index]

func _add_levels():
	var children = get_children()
	for child in children:
		if child is Level:
			levels.append(child)
			child.cleared.connect(_on_level_clear())

func _on_level_clear():
	if current_index < levels.size() - 1:
		get_tree().change_scene_to_file(levels[current_index + 1])
	else:
		print("Max level reached!")

func _process(_delta: float) -> void:
	pass
