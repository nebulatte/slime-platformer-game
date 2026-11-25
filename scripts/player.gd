class_name Player
extends CharacterBody2D

@onready var health: HealthComponent = $HealthComponent
@onready var state_machine: StateMachine = $StateMachine
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var coyote_timer: Timer = $CoyoteTimer

const SPEED = 200.0
const JUMP_VELOCITY = -400.0
const SLOW_WALK_SPEED = 0.5
const MAX_JUMPS = 2
const PUSH_FORCE = 300

var jumps_remaining: int = MAX_JUMPS

func _ready() -> void:
	coyote_timer.timeout.connect(_on_coyote_timeout)
	health.damaged.connect(_on_damaged)
	health.died.connect(_on_died)

func _apply_gravity(delta: float):
	# gravity applies in every state
	if not is_on_floor():
		velocity += get_gravity() * delta

func _apply_horizontal_input():
	sprite.speed_scale = 1
	var speed = Input.get_axis("left", "right") * SPEED
	if Input.is_action_pressed("walk"):
		sprite.speed_scale = 0.5
		speed *= SLOW_WALK_SPEED
	velocity.x = speed
	return speed

func move():
	move_and_slide()
	_push_objects()

func _jump() -> void:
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

func _on_damaged(amount: int):
	pass

func _on_died():
	pass
	
	
