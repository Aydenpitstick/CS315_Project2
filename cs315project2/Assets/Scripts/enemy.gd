extends CharacterBody2D

@export var speed = 100.0
var followPlayer = false
var detectPlayer = false
var target: CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func update_velocity():
	if !target: return
	var direction = (target.global_position - self.global_position).normalized()
	velocity.x = direction.x * speed
	
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	update_velocity()	
	if target == null:
		velocity.x = 0
	move_and_slide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if followPlayer == true:
		$AnimatedSprite2D.play("Follow")
		if velocity.x >= 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	elif detectPlayer == true:
		$AnimatedSprite2D.play("Detect")
	else:
		$AnimatedSprite2D.play("Idle")


func _on_hit_box_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		get_node("/root/GameController").dealDamage()
		$HitBox/Hurt.play()



func _on_detect_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		detectPlayer = true


func _on_detect_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		detectPlayer = false


func _on_follow_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		followPlayer = true
		target = body


func _on_follow_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		target = null
		followPlayer = false
