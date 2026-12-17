extends Area2D

signal cleared

@onready var timer: Timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	if body is not Player:
		return
	print("You passed the level!")
	timer.start()

func _on_timer_timeout() -> void:
	GameState.clear_checkpoint()
	cleared.emit()
