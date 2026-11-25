extends Area2D

const DAMAGE: int = 1

func _ready() -> void:
	character.damaged.connect(_on_body_entered)

func _on_body_entered(character: CharacterBody2D) -> void:
	if character.name == "Player":
		print("damaged the player by ", DAMAGE)
