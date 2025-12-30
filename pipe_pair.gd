extends Area2D

const SPEED = 200.0

# This runs the moment the pipe enters the game
func _ready():
	# Manually connecting the "body_entered" signal to our function below
	body_entered.connect(_on_body_entered)

func _process(delta):
	position.x -= SPEED * delta
	if position.x < -100: 
		queue_free()

func _on_body_entered(body):
	# Make sure your Bird node is named exactly "Bird" in the scene tree!
	if body.name == "Bird":
		get_tree().reload_current_scene()


func _on_score_area_body_entered(body):
	if body.name == "Bird":
		# We call the Global GameManager here!
		GameManager.add_score()
		# Optional: You can disable the shape so it doesn't count twice
		$ScoreArea/CollisionShape2D.set_deferred("disabled", true)
