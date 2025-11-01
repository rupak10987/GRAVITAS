extends Control
@export var pause_menu:Control = null
func _physics_process(delta: float) -> void:
	PointsManager.calculate_gravity_and_collision(delta)
	process_pause()
	return
	
func process_pause():
	if Input.is_action_pressed("pause_play"):
		get_tree().paused = not get_tree().paused
		pause_menu.visible = true
	return
