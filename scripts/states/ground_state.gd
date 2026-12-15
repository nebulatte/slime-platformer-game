class_name GroundState
extends State

var speed: float

func enter() -> void:
	player.jumps_remaining = Player.MAX_JUMPS
	#print("entered ground state")

func update(_delta: float):
	if speed == 0:
		player.sprite.play("idle")
	else:
		player.sprite.flip_h = speed < 0
		player.sprite.play("walk")

func physics_update(_delta: float):
	if not player.is_on_floor():
		player.coyote_timer.start()
		transitioned.emit(self, "AirState")
		return
	
	speed = player._apply_horizontal_input()
	
	if Input.is_action_just_pressed("jump") and player.jumps_remaining > 0:
		player._jump()
		transitioned.emit(self, "AirState")
