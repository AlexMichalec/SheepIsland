extends Node2D
var health = 3
var birth_counter = 10
var score = 0
var hi_score = 0
var game_over = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	birth_counter -= delta
	%Lives.text = "<3".repeat(max(1,health))
	if birth_counter < 0 and not game_over:
		var new_sheep = %sheeps.get_children()[0].duplicate()
		new_sheep.global_position = %BirthMarker.global_position
		%sheeps.add_child(new_sheep)
		birth_counter = 5
	
	if health>0:
		score += delta
		%Score.text = "Your Score: " + str(int(round(score)))
		%Score2.text = "Score: " + str(int(round(score)))
		hi_score = max(hi_score, score)
		%HiScore.text = "High score:" + str(int(round(hi_score)))
	elif not game_over:
		game_over = true
		$GrayRect.visible = true
		birth_counter = 10
		await get_tree().create_timer(1).timeout
		$GrayRect.visible = false
		%GameOver.visible = true
		return
	
	if Input.is_action_just_pressed("ROAR") and game_over and %GameOver.visible:
		print("BACK")
		%GameOver.visible = false
		score = 0
		health = 3
		%dog.global_position = Vector2(581,485)
		for i in range(1,%sheeps.get_child_count()):
			%sheeps.get_children()[i].queue_free()
		%sheeps.get_children()[0].global_position = %BirthMarker.global_position

		var new_sheep = %sheeps.get_children()[0].duplicate()
		new_sheep.global_position = %BirthMarker.global_position
		%sheeps.add_child(new_sheep)
		new_sheep = %sheeps.get_children()[0].duplicate()
		new_sheep.global_position = %BirthMarker.global_position
		%sheeps.add_child(new_sheep)
		new_sheep = %sheeps.get_children()[0].duplicate()
		new_sheep.global_position = %BirthMarker.global_position
		%sheeps.add_child(new_sheep)
		birth_counter = 10
		health = 3
		game_over = false
		
				
