class_name PlayerJump
extends State

func enter() -> void:
	actor.animated_sprites.play("jump")

	var camera_bounce = actor.get_node_or_null("CameraBounce")
	if camera_bounce:
		camera_bounce.jump_bounce()

func physics_update(delta: float) -> void:
	actor.velocity += actor.get_gravity() * delta

	var direction := Input.get_axis("move_left", "move_right")

	if direction != 0:
		actor.velocity.x = direction * actor.SPEED
	else:
		actor.velocity.x = move_toward(actor.velocity.x, 0, actor.DECELERATION)

	if actor.velocity.y >= 0:
		change_state("PlayerFall")
		return

	if actor.is_on_floor() and actor.velocity.y >= 0:
		if direction != 0:
			change_state("PlayerRun")
		else:
			change_state("PlayerIdle")
		return

func update(_delta: float) -> void:
	if actor.velocity.x != 0:
		actor.animated_sprites.flip_h = actor.velocity.x < 0
