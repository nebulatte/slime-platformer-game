extends Area2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	if GameState.has_checkpoint and GameState.checkpoint_position.is_equal_approx(global_position):
		sprite.play("green")
	else:
		sprite.play("red")

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		GameState.set_checkpoint(global_position)
		sprite.play("green")
		
