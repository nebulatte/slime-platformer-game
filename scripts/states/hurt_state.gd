class_name HurtState
extends State

@export var hurt_duration := 0.5
var time_left := 0.0

func enter() -> void:
	player.health.invulnerable = true
	time_left = hurt_duration
	player.sprite.play("hurt")
	var facing := -1.0 if player.sprite.flip_h else 1.0
	player.velocity = Vector2(-facing * 150.0, 100.0)   # knockback
	#print("entered hurt state")

func exit() -> void:
	player.health.invulnerable = false

func update(_delta: float) -> void:
	pass

func physics_update(delta: float) -> void:
	player._apply_gravity(delta)
	# no input here: the player is stunned
	player.velocity.x = move_toward(player.velocity.x, 0.0, 600.0 * delta)

	time_left -= delta
	if time_left <= 0.0:
		transitioned.emit(self, "GroundState" if player.is_on_floor() else "AirState")
