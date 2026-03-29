extends CharacterBody2D
var speed = -50
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
	if is_on_wall():
		speed *= -1
		$Sprite2D.flip_h = (speed > 0)
	velocity.x = speed
	move_and_slide()
	
func die():
	queue_free()


func _on_stomp_body_entered(body):
	if body.name == "Player":
		if body.velocity.y > 0:
			die()
			body.velocity.y = -400
		else:
			body.take_damage()
