extends CharacterBody2D

var SPEED;
const WALK_SPEED = 75;
const RUN_SPEED = 150;
#var SPEED = 150
const JUMP_VELOCITY = -600.0

@onready var sprite = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	SPEED = RUN_SPEED;

	if Input.is_action_pressed("walk"):
		SPEED = WALK_SPEED;
	else:
		SPEED = RUN_SPEED;
	
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	#handle walk # i dont know why it works ??
	#if Input.is_action_just_pressed("walk"):
	#	SPEED = SPEED * 0.5

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if is_on_floor() && direction != 0:
		sprite.play("run_left")
	elif is_on_floor():
		sprite.play("idle")
	elif !is_on_floor():
		sprite.play("jump")
	
	if direction < 0:
		sprite.flip_h = false 
	elif direction > 0:
		sprite.flip_h = true

	move_and_slide()
