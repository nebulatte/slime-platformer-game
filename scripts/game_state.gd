extends Node

@onready var player: Player

var initial_position: Vector2
var respawn_position : Vector2 = initial_position
var has_checkpoint : bool = false

func set_player(character: Player):
	player = character

func set_initial_position(pos: Vector2):
	initial_position = pos
	if not has_checkpoint:
		respawn_position = pos
	print("spawn point: ", initial_position)

func set_checkpoint(pos: Vector2):
	respawn_position = pos
	has_checkpoint = true

func clear_checkpoint():
	respawn_position = initial_position
	has_checkpoint = false
