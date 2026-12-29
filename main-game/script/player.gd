extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -800.0
const MIDLINE_Y = 302.0  # your marker's height

@onready var anim = $AnimatedSprite2D


func _physics_process(delta: float) -> void:

	# 1 = normal gravity, -1 = reversed (above the midline)
	var g := -1 if global_position.y < MIDLINE_Y else 1
	up_direction = Vector2(0, -g)  # roof counts as floor
	anim.flip_v = g == -1          # turn character upside down

	# Apply gravity
	if not is_on_floor():
		velocity += get_gravity() * g * delta

	# Handle jumping
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY * g

	# Handle horizontal movement
	var direction := Input.get_axis("ui_left", "ui_right")

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Move the player
	move_and_slide()

	# Handle animations
	if not is_on_floor():
		anim.play("jump")
	elif direction != 0:
		anim.play("walk")
	else:
		anim.play("idle")

	# Flip character based on direction
	if direction > 0:
		anim.flip_h = false
	elif direction < 0:
		anim.flip_h = true
