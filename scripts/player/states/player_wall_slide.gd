class_name PlayerWallSlide
extends State

func enter() -> void:
	actor.animated_sprites.play("fall")

func physics_update(delta: float) -> void:
	var wall_dir: float = actor.get_wall_direction()

	if not actor.is_touching_wall() or actor.is_on_floor() or not actor.is_pressing_towards_wall():
		if actor.is_on_floor():
			var direction: float = Input.get_axis("move_left", "move_right")
			if direction != 0:
				change_state("PlayerRun")
			else:
				change_state("PlayerIdle")
		else:
			change_state("PlayerFall")
		return

	if Input.is_action_just_pressed("jump") and actor.can_wall_jump:
		var jump_wall_dir: float = wall_dir
		actor.velocity.x = jump_wall_dir * actor.WALL_JUMP_HORIZONTAL
		actor.velocity.y = actor.WALL_JUMP_VERTICAL
		actor.animated_sprites.flip_h = jump_wall_dir > 0
		actor.disable_wall_jump()
		change_state("PlayerJump")
		return

	actor.velocity.y = min(actor.velocity.y, actor.WALL_SLIDE_SPEED)
	actor.velocity.x = 0

	actor.animated_sprites.flip_h = wall_dir < 0

func update(_delta: float) -> void:
	pass
