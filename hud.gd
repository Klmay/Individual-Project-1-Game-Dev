extends CanvasLayer

@onready var control: Control = $Control
@onready var lives: Label = $Control/MarginContainer/Lives
@onready var flowers: Label = $Control/MarginContainer/Flowers


func _ready():
	var player = get_tree().get_first_node_in_group("player")
	player.lives_changed.connect(_on_lives_changed)
	player.flowers_changed.connect(_on_flowers_changed)

func _on_lives_changed(new_lives):
	lives.text = "Lives: " + str(new_lives)

func _on_flowers_changed(new_flowers):
	flowers.text = "Flowers: " + str(new_flowers)
