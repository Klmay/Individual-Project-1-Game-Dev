extends CharacterBody2D

signal lives_changed(new_lives)
signal flowers_changed(new_flowers)

var lives = 3
var flowers = 0
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var start_position = Vector2.ZERO

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
		
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction = Input.get_axis("left", "right")
	velocity.x = direction * SPEED if direction else move_toward(velocity.x, 0, SPEED)
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collider = get_slide_collision(i).get_collider()
		if collider.is_in_group("enemy"):
			take_damage()

func _ready():
	start_position = global_position
	await get_tree().process_frame 
	var hud = get_tree().get_first_node_in_group("hud")
	if hud:
		lives_changed.connect(hud._on_lives_changed)
		flowers_changed.connect(hud._on_flowers_changed)
		lives_changed.emit(lives)
		flowers_changed.emit(flowers)

func take_damage():
	lives -= 1
	lives_changed.emit(lives)
	if lives <= 0: get_tree().reload_current_scene()
	else: 
		global_position = Vector2(0, 0)

func collect_flower():
	flowers += 1
	flowers_changed.emit(flowers)
