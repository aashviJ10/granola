extends CharacterBody2D

@export var movementSpeed = 300

var score = 0
var bricksDestroyed = 0
var background

func _ready():
	velocity = Vector2(20, movementSpeed)
	background = get_tree().get_first_node_in_group("background")
	
	if background == null:
		print("ERROR: Background group not found.")
		
func _physics_process(delta):
	var steps = 4
	var step_delta = delta / steps
	
	for i in range(steps):
		if velocity == Vector2.ZERO:
			break
			
		var collision = move_and_collide(velocity * step_delta)
		
		if collision:
			var hit = collision.get_collider()
			
			velocity = velocity.bounce(collision.get_normal())
			
			if hit.is_in_group("bricks"):
				score += 10
				bricksDestroyed += 1
				
				
				get_parent().get_node("ScoreLabel").text = "Score:" + str(score)
				
				var remaining_bricks = get_tree().get_nodes_in_group("bricks").size()
				
				hit.queue_free()
				
				if bricksDestroyed % 5 == 0:
					velocity *= 1.2
					
				if background != null:
					if score == 50:
						background.color = Color("#402060")
					if score == 100:
						background.color = Color("#164E63")
					if score == 150:
						background.color = Color("#654321")
					if score == 200:
						background.color = Color("#1E3A3D")
					if score == 250:
						background.color = Color("#2B3322")
					if score == 300:
						background.color = Color("#2C221E")
					if score == 330:
						background.color = Color("#D4AF37")
				if remaining_bricks == 1:
					get_parent().get_node("VictoryLabel").visible = true
					velocity = Vector2.ZERO
					
				break
