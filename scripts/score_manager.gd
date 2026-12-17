extends Node

signal score_changed(score: int, max_score: int)

var current_level : Level
var playing_level : bool = false
var score : int = 0
var max_score: int

func _ready() -> void:
	pass

func start_level(total: int):
	playing_level = true
	max_score =  total
	score_changed.emit(score, total)

func left_level():
	playing_level = false
	current_level = null
	reset_score()

func reset_score():
	score = 0
	max_score = 0

func add_coin():
	score += 1
	score_changed.emit(score, max_score)
	print("+1 coin!")
	print("current score: ", score, " / ", max_score)

func save_score(level: Level):
	level.score = score
	left_level()
