extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_exited(body: Node2D) -> void:
	if body is StaticBody2D:
		return
	body.land_counter -= 1
	print(1)


func _on_body_entered(body: Node2D) -> void:
	if body is StaticBody2D:
		return
	body.land_counter += 1
	print(2)
