extends Node

var num_levels = 1
var current_level = 1

func restart():
	current_level = 1

func next_level():
	current_level += 1
	if current_level <= num_levels:
		var level_num = str(current_level).pad_zeros(2)
		var path = "res://levels/Level" + level_num + ".tscn"
		get_tree().change_scene_to_file(path)
	else:
		get_tree().change_scene_to_file("res://levels/winning.tscn")
