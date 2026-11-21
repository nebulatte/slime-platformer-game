extends State
class_name GroundState

func Enter() -> void:
	player.jumps_remaining = Player.MAX_JUMPS
	print("entered ground state")

func Update(delta: float):
	pass

func Physics_Update(delta: float):
	if not player.is_on_floor():
		player.coyote_timer.start()
		Transitioned.emit(self, "airstate")
		return
	
	var speed: float = player._apply_horizontal_input()
	if speed == 0:
		player.sprite.play("idle")  # swap in your run animation here
	else:
		player.sprite.flip_h = speed < 0
		player.sprite.play("walk")
	
	if Input.is_action_just_pressed("jump") and player.jumps_remaining > 0:
		player._jump()
		Transitioned.emit(self, "airstate")
