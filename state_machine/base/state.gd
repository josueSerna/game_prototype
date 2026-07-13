class_name State
extends Node

var actor: Node
var state_machine: Node

func _ready() -> void:
	await get_tree().process_frame
	state_machine = get_parent()
	actor = state_machine.owner

func enter() -> void:
	pass

func exit() -> void:
	pass

func physics_update(_delta: float) -> void:
	pass

func update(_delta: float) -> void:
	pass

func change_state(state_name: String) -> void:
	state_machine.change_state(state_name)
