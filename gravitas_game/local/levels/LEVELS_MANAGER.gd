extends Control
@export var pause_menu:Control = null
@export var current_level:int = 1

func _ready() -> void:
	ShipManager.ship_docked.connect(next_level)
	return

func next_level():
	var next_level = current_level + 1
	SAVES.unlock_level(str(next_level))
	ShipManager.reset()
	PointsManager.reset()
	get_tree().change_scene_to_file("res://local/menu/level_select.tscn")
	return

func _physics_process(delta: float) -> void:
	PointsManager.calculate_gravity_and_collision(delta)
	process_pause()
	return
	
func process_pause():
	if Input.is_action_pressed("pause_play"):
		get_tree().paused = not get_tree().paused
		pause_menu.visible = true
	return
