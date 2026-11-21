extends Node
class_name StateMachine

@export var initial_state: State

@onready var player: Player = owner as Player

var current_state: State
var states: Dictionary = {}

func _ready() -> void:
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.player = player
			child.Transitioned.connect(_on_child_transition)
	
	if initial_state:
		current_state = initial_state
		current_state.Enter()
	
	print("states: ", states.keys(), " | initial: ", initial_state, " | player: ", player)

func _process(delta: float) -> void:
	if current_state:
		current_state.Update(delta)
	
func _physics_process(delta: float) -> void:
	if current_state:
		current_state.Physics_Update(delta)
		player.move()

func _on_child_transition(state, new_state_name):
	if state != current_state: 
		return # if given state does not equal new state
		
	var new_state = states.get(new_state_name.to_lower())
	if !new_state:
		return # if there is no new state
	
	if current_state:
		current_state.Exit() # if there is a present state
	
	current_state = new_state
	current_state.Enter()
