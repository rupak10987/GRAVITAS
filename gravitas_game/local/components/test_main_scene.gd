extends Control
#func _process(delta: float) -> void:
	#PointsManager.calculate_gravity_and_collision(delta)
	#pass
func _physics_process(delta: float) -> void:
	PointsManager.calculate_gravity_and_collision(delta)
	return
