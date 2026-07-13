class_name StateMachine
extends Node

@export var initial_state: String = ""

var current_state: State
var states: Dictionary = {}
var previous_state: State
var actor: Node

func _ready() -> void:
	await get_tree().process_frame
	actor = owner

	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child

	if initial_state != "":
		change_state(initial_state)

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)

func change_state(new_state: String) -> void:
	var state_key = new_state.to_lower()

	if not states.has(state_key):
		push_error("State not found: " + new_state)
		return

	if current_state:
		current_state.exit()
		previous_state = current_state

	current_state = states[state_key]
	current_state.enter()

func get_previous_state_name() -> String:
	if previous_state:
		return previous_state.name.to_lower()
	return ""
