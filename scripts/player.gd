class_name Player
extends CharacterBody2D

@onready var health: HealthComponent = $HealthComponent
@onready var state_machine: StateMachine = $StateMachine
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var coyote_timer: Timer = $CoyoteTimer
@onready var death_timer: Timer = $DeathTimer

const SPEED = 200.0
const JUMP_VELOCITY = -400.0
const SLOW_WALK_SPEED = 0.5
const MAX_JUMPS = 2
const PUSH_FORCE = 300

var jumps_remaining: int = MAX_JUMPS
var can_move: bool = true

func _ready() -> void:
	coyote_timer.timeout.connect(_on_coyote_timeout)
	health.health_changed.connect(_print_current_health)
	health.damaged.connect(_on_damaged)
	health.died.connect(_on_death)
	death_timer.timeout.connect(_on_death_timer_timeout)
	Global.get_player(self)
	can_move = true
	if not GameState.has_checkpoint:
		GameState.set_initial_position(global_position)
	if GameState.has_checkpoint:
		global_position = GameState.checkpoint_position

func _apply_gravity(delta: float):
	# gravity applies in every state
	if not is_on_floor():
		velocity += get_gravity() * delta

func _apply_horizontal_input() -> float:
	if not can_move:
		return 0
	sprite.speed_scale = 1
	var speed = Input.get_axis("left", "right") * SPEED
	if Input.is_action_pressed("walk") and is_on_floor():
		sprite.speed_scale = 0.5
		speed *= SLOW_WALK_SPEED
	velocity.x = speed
	return speed

func move():
	move_and_slide()
	_push_objects()

func _jump() -> void:
	if not can_move:
		return
	velocity.y = JUMP_VELOCITY      # launches immediately
	coyote_timer.stop()
	sprite.play("jump_charge")      # visual only
	jumps_remaining -= 1
	
func _on_coyote_timeout() -> void:
	jumps_remaining = mini(jumps_remaining, MAX_JUMPS - 1)
	
func _push_objects() -> void:
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var collider := collision.get_collider()
		if collider is RigidBody2D:
			var push_dir := Vector2(-collision.get_normal().x, 0)
			collider.apply_central_impulse(push_dir * PUSH_FORCE)

func _on_damaged():
	state_machine.transition_to("HurtState")

func _on_death():
	print("PLAYER DIED!")
	get_node("CollisionShape2D").queue_free()
	get_node("Camera2D").position_smoothing_speed = 0
	ScoreManager.reset_score()
	GameState.clear_checkpoint()
	death_timer.start()

func _on_death_timer_timeout() -> void:
	Global.death_screen()

func _print_current_health(current_health: int, max_health: int) -> void:
	print("health: ", current_health, " / ", max_health)
