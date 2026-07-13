class_name CameraBounce
extends Node2D

@export var bounce_intensity: float = 8.0
@export var bounce_duration: float = 0.15
@export var land_bounce_intensity: float = 5.0
@export var land_bounce_duration: float = 0.1

var camera: Camera2D
var bounce_tween: Tween
var base_offset: Vector2 = Vector2.ZERO

func _ready() -> void:
	camera = get_node_or_null("Camera2D")
	if not camera:
		push_error("CameraBounce necesita un hijo Camera2D")
		return

	base_offset = camera.position
	global_position = get_parent().global_position

func _process(_delta: float) -> void:
	global_position = get_parent().global_position

func jump_bounce() -> void:
	if not camera:
		return

	if bounce_tween and bounce_tween.is_valid():
		bounce_tween.kill()

	bounce_tween = create_tween()
	bounce_tween.set_trans(Tween.TRANS_SINE)
	bounce_tween.set_ease(Tween.EASE_OUT)

	camera.position = base_offset + Vector2(0, bounce_intensity)

	bounce_tween.tween_property(camera, "position", base_offset, bounce_duration)

func land_bounce() -> void:
	if not camera:
		return

	if bounce_tween and bounce_tween.is_valid():
		bounce_tween.kill()

	bounce_tween = create_tween()
	bounce_tween.set_trans(Tween.TRANS_SINE)
	bounce_tween.set_ease(Tween.EASE_OUT)

	camera.position = base_offset + Vector2(0, land_bounce_intensity)

	bounce_tween.tween_property(camera, "position", base_offset, land_bounce_duration)
