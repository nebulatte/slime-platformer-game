class_name StateMachine
extends Node

@export var initial_state: State

@onready var player: Player = owner as Player

var current_state: State
var states: Dictionary = {}

func _ready() -> void:
	_add_states()
	if initial_state:
		current_state = initial_state
		current_state.enter()
	#print("states: ", states.keys(), " | initial: ", initial_state, " | player: ", player)

func _add_states():
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.player = player
			child.transitioned.connect(_on_child_transition)

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)
	
func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)
		player.move()

func _on_child_transition(state, new_state_name):
	if state == current_state: 
		transition_to(new_state_name)

func transition_to(new_state_name: String):
	var new_state = states.get(new_state_name.to_lower())
	if !new_state:
		print("There is no such state: " + new_state_name)
		return
	if new_state == current_state:
		print("The new state is the same as the current state")
		return
	if current_state:
		current_state.exit() # if there is a present state
	current_state = new_state
	current_state.enter()
