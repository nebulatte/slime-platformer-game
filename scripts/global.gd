# Global
extends Node

signal player_registered(player: Player)

var player: Player
var current_level: Level

func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("menu"):
		current_level.pause_menu.visible = !current_level.pause_menu.visible
		get_tree().paused = !get_tree().paused

func get_player(character: Player):
	player = character
	player_registered.emit(character)

func get_level(level: Level):
	current_level = level

func death_screen():
	print("YOU DIED! TRY AGAIN!")
	return
