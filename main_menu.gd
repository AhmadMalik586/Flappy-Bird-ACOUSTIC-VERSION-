extends Control




func _on_button_pressed() -> void:
		# Reset the score in the global manager before starting
	GameManager.score = 0
	# Change "main.tscn" to the exact name of your game scene file
	get_tree().change_scene_to_file("res://main.tscn")
	pass # Replace with function body.
