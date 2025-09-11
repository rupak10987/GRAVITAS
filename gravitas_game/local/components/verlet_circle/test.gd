extends Control

func _ready() -> void:
	return

func _process(delta: float) -> void:
	PointsManager.calculate_gravity_and_collision()
	pass
