extends Sprite2D
var direction_counter = 0
var direction = Vector2()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	direction_counter -= delta
	if direction_counter <= 0:
		direction = Vector2(1,0).rotated(randf_range(0,PI*2))
		direction_counter = 2
	else:
		position += direction

func roared(dog_position):
	direction = (global_position - dog_position).normalized()
	direction_counter = 3
