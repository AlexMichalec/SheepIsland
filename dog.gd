extends CharacterBody2D
var SPEED = 200
var land_counter = 0
var roar_counter = 0.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_tree().current_scene.health <= 0:
		roar_counter = 0.5
		return
	roar_counter -= delta
	SPEED = 150 if land_counter == 0 else 300
	velocity = Vector2()
	if Input.is_action_pressed("UP"):
		velocity.y = -SPEED
	if Input.is_action_pressed("DOWN"):
		velocity.y = SPEED
	if Input.is_action_pressed("LEFT"):
		velocity.x = -SPEED
	if Input.is_action_pressed("RIGHT"):
		velocity.x = SPEED
	if Input.is_action_just_pressed("ROAR"):
		roar()
	print(velocity)
	move_and_slide()
	
func roar():
	if get_tree().current_scene.health <1 or roar_counter>0:
		return
	play_roar_sound()
	%roar1.visible = true
	await get_tree().create_timer(0.1).timeout
	%roar1.visible = false
	for sheep in %sheeps.get_children():
		if (sheep.global_position - global_position).length() < 100:
			sheep.roared(global_position)
	%roar2.visible = true
	await get_tree().create_timer(0.1).timeout
	%roar2.visible = false
	%roar3.visible = true
	await get_tree().create_timer(0.1).timeout
	%roar3.visible = false
	%roar4.visible = true
	await get_tree().create_timer(0.1).timeout
	%roar4.visible = false

func play_roar_sound():
	var start_value = 0.2 * randi_range(0,7)
	%RoarSound.play(start_value)
	await get_tree().create_timer(0.2).timeout
	%RoarSound.stop()
