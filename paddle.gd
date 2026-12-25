extends CharacterBody2D

@export var movementSpeed = 500

func _physics_process(delta):
	if Input.is_action_pressed("ui_left"):
		position.x -= movementSpeed * delta
	if Input.is_action_pressed("ui_right"):
		position.x += movementSpeed * delta
	position.x = clamp(position.x, 141, 1012)
