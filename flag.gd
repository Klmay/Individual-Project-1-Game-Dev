extends Area2D

func _on_body_entered(body):
	if body.is_in_group("player"):
		var the_menu = get_tree().root.find_child("Winning", true, false)
		if the_menu:
			the_menu.show()
			get_tree().paused = true
