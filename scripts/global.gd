# Global
extends Node

signal player_registered(player: Player)

var player: Player
var current_level: Level

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("menu"):
		show_pause_menu()

func show_pause_menu():
	if not is_instance_valid(current_level):
		return
	var menu := current_level.pause_menu
	menu.visible = not menu.visible
	get_tree().paused = not get_tree().paused

func get_player(character: Player):
	player = character
	player_registered.emit(character)

func get_level(level: Level):
	current_level = level

func death_screen():
	print("YOU DIED! TRY AGAIN!")
	current_level.death_screen.visible = true
	current_level.hud.visible = false
	return

func win_screen():
	print("YOU WON! GREAT JOB!")
	current_level.win_screen.visible = true
	current_level.hud.visible = false
	player.can_move = false
	return
