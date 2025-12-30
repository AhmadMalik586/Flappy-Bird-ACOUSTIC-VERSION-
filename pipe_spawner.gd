extends Node2D

# Drag your pipe_pair.tscn into this slot in the Inspector!
@export var pipe_scene: PackedScene

func _on_timer_timeout():
	spawn_pipe()

func spawn_pipe():
	# 1. Create a copy of the pipe blueprint
	var new_pipe = pipe_scene.instantiate()
	
	# 2. Add it to the world (Main scene)
	get_tree().current_scene.add_child(new_pipe)
	
	# 3. Position it: 700 is safely off-screen to the right
	# The Y range (150 to 500) ensures it's not too high or low
	new_pipe.position = Vector2(700, randf_range(150, 500))
