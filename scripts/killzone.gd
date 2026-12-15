extends Area2D

@onready var timer: Timer = $Timer
const DAMAGE: int = 1
var player: Player

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		player = body
		body.health.take_damage(DAMAGE)
		print("You fell off the map!")
		timer.start()

func _on_timer_timeout() -> void:
	player.global_position = GameState.checkpoint_position
