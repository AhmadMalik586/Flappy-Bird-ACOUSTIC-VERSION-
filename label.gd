extends Label

func _process(delta):
	# Update the text to match the global score
	text = str(GameManager.score)
