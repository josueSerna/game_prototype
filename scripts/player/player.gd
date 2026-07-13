extends CharacterBody2D

const SPEED = 300.0
const DECELERATION = 15.0
const JUMP_VELOCITY = -400.0

@onready var animated_sprites: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	move(delta)
	animated_move()
	move_and_slide()

func move(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("move_left", "move_right")

	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, DECELERATION)

func animated_move() -> void:
	if velocity.x != 0:
		animated_sprites.flip_h = velocity.x < 0

	if !is_on_floor():
		if velocity.y >= 0:
			if animated_sprites.animation != "curb":
				animated_sprites.play("curb")
		else:
			if animated_sprites.animation != "jump":
				animated_sprites.play("jump")
		return

	if Input.get_axis("move_left", "move_right") == 0 and abs(velocity.x) > 20:
		if animated_sprites.animation != "curb":
			animated_sprites.play("curb")
		return

	if abs(velocity.x) > 0:
		if animated_sprites.animation != "run":
			animated_sprites.play("run")
	else:
		if animated_sprites.animation != "idle":
			animated_sprites.play("idle")
