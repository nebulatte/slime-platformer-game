class_name LevelManager
extends Node

var levels: Array[PackedScene] = []
var current_level: PackedScene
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
			child.cleared.connect(load_next_level)

func load_next_level():
	if current_index < levels.size() - 1:
		get_tree().change_scene_to_packed(levels[current_index+1])
	else:
		print("Max level reached!")

func _process(_delta: float) -> void:
	pass
