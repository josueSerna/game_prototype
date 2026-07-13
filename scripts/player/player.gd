class_name Player
extends CharacterBody2D

const SPEED: float = 300.0
const DECELERATION: float = 15.0
const JUMP_VELOCITY: float = -400.0

@onready var animated_sprites: AnimatedSprite2D = $AnimatedSprite2D
@onready var state_machine: StateMachine = $StateMachine

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	move_and_slide()
