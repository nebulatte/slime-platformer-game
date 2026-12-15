class_name HealthComponent
extends Node

signal health_changed(current: int, maximum: int)
signal damaged
signal died

@export var max_health: int = 3

var current_health: int
var invulnerable: bool = false

func _ready() -> void:
	current_health = max_health

func take_damage(amount: int):
	if invulnerable or current_health <= 0:
		return    # already died, ignore
	current_health = maxi(current_health - amount, 0)
	damaged.emit()
	health_changed.emit(current_health, max_health)
	if current_health == 0:    #died from the damage
		died.emit()
