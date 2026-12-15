extends Area2D

signal cleared

@onready var timer: Timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	if body is not Player:
		return
	print("You passed the level!")
	cleared.emit()
	timer.start()

func _on_timer_timeout() -> void:
	GameState.clear_checkpoint()
	get_tree().change_scene_to_file("res://levels/level_3.tscn")
