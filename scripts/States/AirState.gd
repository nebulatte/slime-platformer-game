extends State
class_name AirState

func Enter() -> void:
	if player.sprite.animation != "jump_charge":
		player.sprite.play("fall")
	print("entered air state")

func Update(delta: float) -> void:
	pass

func Physics_Update(delta: float) -> void:
	if player.is_on_floor():
		Transitioned.emit(self, "groundstate")
		return
	
	player._apply_gravity(delta)
	player._apply_horizontal_input()

	var sprite: AnimatedSprite2D = player.sprite
	if sprite.animation == "jump_charge" and not sprite.is_playing():
		sprite.play("fall")
		
	if Input.is_action_just_pressed("jump") and player.jumps_remaining > 0:
		player._jump()
