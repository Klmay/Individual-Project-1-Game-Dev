extends Area2D

func _on_body_entered(body):
	if body.has_method("collect_flower"):
		body.collect_flower()
		queue_free()
