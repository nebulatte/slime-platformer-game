extends Area2D

@export var damage: int = 1

func _on_body_entered(body: Node2D) -> void:
	var health = body.get_node_or_null("HealthComponent")
	if !health:
		return
	health.take_damage(damage)
	if health.invulnerable == false:
		print("damaged player by ", damage)
