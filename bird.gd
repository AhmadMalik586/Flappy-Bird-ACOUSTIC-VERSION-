extends CharacterBody2D

const GRAVITY = 1000.0
const JUMP_VELOCITY = -400.0

func _physics_process(delta):
	# 1. Apply Gravity
	velocity.y += GRAVITY * delta
	
	# 2. Handle Jump
	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_VELOCITY
	
	# 3. Precise Animation Logic
	if velocity.y < -200:
		$AnimatedSprite2D.frame = 0 
	elif velocity.y > 150:
		$AnimatedSprite2D.frame = 2 
	else:
		$AnimatedSprite2D.frame = 1 
	
	# 4. Move the bird
	move_and_slide()
	
	# 5. Handle Death (Floor, Ceiling, or Walls/Pipes)
	if is_on_floor() or is_on_wall() or position.y < 0:
		# RESET SCORE FIRST
		GameManager.reset_score()
		# THEN RELOAD
		get_tree().reload_current_scene()
