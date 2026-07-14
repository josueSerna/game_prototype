class_name PlayerRun
extends State

func enter() -> void:
	actor.animated_sprites.play("run")

func physics_update(_delta: float) -> void:
	if not actor.is_on_floor():
		if actor.velocity.y < 0:
			change_state("PlayerJump")
		else:
			change_state("PlayerFall")
		return

	var direction := Input.get_axis("move_left", "move_right")

	if direction == 0:
		change_state("PlayerIdle")
		return

	if Input.is_action_just_pressed("jump") and actor.is_on_floor():
		actor.velocity.y = actor.JUMP_VELOCITY
		change_state("PlayerJump")
		return

	actor.velocity.x = direction * actor.SPEED

func update(_delta: float) -> void:
	if actor.velocity.x != 0:
		actor.animated_sprites.flip_h = actor.velocity.x < 0
