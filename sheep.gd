extends CharacterBody2D
var direction_counter = 0
var direction = Vector2()
var land_counter = 0
var new_born = true
var new_born_counter = 3
var speed = 40

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_tree().current_scene.health <= 0:
		return
	new_born_counter -= delta
	if new_born_counter < 0:
		new_born = false
	if land_counter == 0:
		if not new_born:
			get_tree().current_scene.health -= 1
			queue_free()
	direction_counter -= delta
	if direction_counter <= 0:
		direction = Vector2(1,0).rotated(randf_range(0,PI*2))
		direction_counter = 2
	else:
		velocity = direction * speed
		move_and_slide()

func roared(dog_position):
	direction = (global_position - dog_position).normalized()
	direction_counter = 3
