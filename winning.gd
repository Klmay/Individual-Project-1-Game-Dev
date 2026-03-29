extends Control

func _ready():
	hide()
	process_mode = Node.PROCESS_MODE_ALWAYS

func _input(event):
	if visible and event.is_action_pressed("ui_accept"):
		get_tree().paused = false
		get_tree().reload_current_scene()
