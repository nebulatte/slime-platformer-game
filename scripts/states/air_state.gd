class_name AirState
extends State

func Enter() -> void:
	player.coyote_timer.stop()
	if player.sprite.animation != "jump_charge":
		player.sprite.play("fall")
	print("entered air state")

# visual updates frame by frame
func Update(_delta: float) -> void:
	var sprite: AnimatedSprite2D = player.sprite
	if sprite.animation == "jump_charge" and not sprite.is_playing():
		sprite.play("fall")

# physics updates frame by frame
func Physics_Update(delta: float) -> void:
	if player.is_on_floor():
		Transitioned.emit(self, "GroundState")
		return
	
	player._apply_gravity(delta)
	player._apply_horizontal_input()

	if Input.is_action_just_pressed("jump") and player.jumps_remaining > 0:
		player._jump()
