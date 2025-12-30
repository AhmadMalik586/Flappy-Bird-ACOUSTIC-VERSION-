extends Label

func _process(_delta):
	# This forces the text to update every single frame
	# str() converts the number 0 into the text "0"
	text = str(GameManager.score)
