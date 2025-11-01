extends CharacterBody2D

var onLadder = false
const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		$AnimatedSprite2D.play("Jump")

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		$Jump.play()
		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		if is_on_floor():
			$AnimatedSprite2D.play("Walk")
		if velocity.x > 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if is_on_floor():
			$AnimatedSprite2D.play("Idle")
	
	var climb = Input.get_axis("up", "down")
	if onLadder == true:
		if climb:
			velocity.y = climb * SPEED
	move_and_slide()


func _on_ladder_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		onLadder = true



func _on_ladder_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		onLadder = false
