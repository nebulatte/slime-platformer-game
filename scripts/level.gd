class_name Level
extends Node

@onready var player: Player = get_node("Player") as Player
@onready var initial_position: Vector2 = player.global_position
@onready var win_component = get_node("WinArea")
@onready var hud: CanvasLayer = $LevelStructure/Hud
@onready var pause_menu: CanvasLayer = $LevelStructure/PauseMenu
@onready var death_screen: CanvasLayer = $LevelStructure/DeathScreen
@onready var win_screen: CanvasLayer = $LevelStructure/WinScreen

var score: int
var max_score: int = 0

func _ready() -> void:
	win_component.cleared.connect(passed_level)
	GameState.set_initial_position(initial_position)
	Global.get_level(self)
	hud.visible = true
	setup_coins()

func setup_coins():
	var coins := get_node_or_null("Coins")
	if coins:
		max_score = coins.get_child_count()
		for coin in coins.get_children():
			coin.coin_taken.connect(ScoreManager.add_coin)
	ScoreManager.start_level(max_score)
	print("total coins: ", max_score)

func passed_level():
	ScoreManager.save_score(self)
	GameState.clear_checkpoint()
	Global.win_screen()
	print("FINAL SCORE: ", score, " / ", max_score)
