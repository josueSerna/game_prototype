class_name Player
extends CharacterBody2D

const SPEED: float = 300.0
const DECELERATION: float = 15.0
const JUMP_VELOCITY: float = -400.0
const WALL_SLIDE_SPEED: float = 100.0
const WALL_JUMP_HORIZONTAL: float = 350.0
const WALL_JUMP_VERTICAL: float = -420.0
const WALL_JUMP_COOLDOWN: float = 0.15

var can_wall_jump: bool = true
var wall_jump_timer: float = 0.0
var just_wall_jumped: bool = false
var is_wall_jumping: bool = false

@onready var animated_sprites: AnimatedSprite2D = $AnimatedSprite2D
@onready var state_machine: StateMachine = $StateMachine
@onready var wall_check_left: RayCast2D = $WallCheckLeft
@onready var wall_check_right: RayCast2D = $WallCheckRight

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if not can_wall_jump:
		wall_jump_timer += delta
		if wall_jump_timer >= WALL_JUMP_COOLDOWN:
			can_wall_jump = true
			wall_jump_timer = 0.0
			just_wall_jumped = false
			is_wall_jumping = false

	move_and_slide()

func is_touching_wall() -> bool:
	return wall_check_left.is_colliding() or wall_check_right.is_colliding()

func get_wall_direction() -> float:
	if wall_check_right.is_colliding():
		return -1.0
	elif wall_check_left.is_colliding():
		return 1.0
	return 0.0

func is_pressing_towards_wall() -> bool:
	var wall_dir: float = get_wall_direction()
	var input_dir: float = Input.get_axis("move_left", "move_right")

	if wall_dir == 0:
		return false

	return input_dir == wall_dir

func disable_wall_jump() -> void:
	can_wall_jump = false
	just_wall_jumped = true
	is_wall_jumping = true

func enable_wall_jump() -> void:
	can_wall_jump = true
	just_wall_jumped = false
	is_wall_jumping = false
