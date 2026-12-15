extends Area2D

signal coin_taken

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		coin_taken.emit()
		queue_free()
		return
