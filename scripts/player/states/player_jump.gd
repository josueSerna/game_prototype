class_name PlayerJump
extends State

var wall_jump_lock: bool = false
var wall_jump_timer: float = 0.0
const WALL_JUMP_LOCK_TIME: float = 0.2

func enter() -> void:
	actor.animated_sprites.play("jump")

	if not actor.is_wall_jumping:
		var camera_bounce = actor.get_node_or_null("CameraBounce")
		if camera_bounce:
			camera_bounce.jump_bounce()

	wall_jump_lock = actor.is_wall_jumping
	wall_jump_timer = 0.0

func physics_update(delta: float) -> void:
	if wall_jump_lock:
		wall_jump_timer += delta
		if wall_jump_timer >= WALL_JUMP_LOCK_TIME:
			wall_jump_lock = false

	actor.velocity += actor.get_gravity() * delta

	if not wall_jump_lock:
		var direction: float = Input.get_axis("move_left", "move_right")

		if direction != 0:
			actor.velocity.x = direction * actor.SPEED
		else:
			actor.velocity.x = move_toward(actor.velocity.x, 0, actor.DECELERATION)

		if actor.is_touching_wall() and not actor.is_on_floor() and actor.is_pressing_towards_wall() and not actor.just_wall_jumped:
			change_state("PlayerWallSlide")
			return

		if Input.is_action_just_pressed("jump") and actor.is_touching_wall() and not actor.is_on_floor() and actor.can_wall_jump:
			wall_jump()
			return

	if actor.velocity.y >= 0:
		change_state("PlayerFall")
		return

	if actor.is_on_floor():
		var direction: float = Input.get_axis("move_left", "move_right")
		if direction != 0:
			change_state("PlayerRun")
		else:
			change_state("PlayerIdle")
		return

func wall_jump() -> void:
	var wall_dir: float = actor.get_wall_direction()
	actor.velocity.x = wall_dir * actor.WALL_JUMP_HORIZONTAL
	actor.velocity.y = actor.WALL_JUMP_VERTICAL
	actor.animated_sprites.flip_h = wall_dir > 0
	actor.disable_wall_jump()
	wall_jump_lock = true
	wall_jump_timer = 0.0

func update(_delta: float) -> void:
	if actor.velocity.x != 0:
		actor.animated_sprites.flip_h = actor.velocity.x < 0
