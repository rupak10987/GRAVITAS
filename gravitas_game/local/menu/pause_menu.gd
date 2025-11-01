extends Control
@export var pause_menu_indicator:Node2D = null
@export var current_level:String = "1"
const menu_path:String = "res://local/menu/main_menu.tscn"

func _ready() -> void:
	visible = false
	pass 



func _process(delta: float) -> void:
	pass


func _on_resume_pressed() -> void:
	visible = false
	pause_menu_indicator.visible = true
	get_tree().paused = not get_tree().paused
	pass # Replace with function body.


func _on_restart_pressed() -> void:
	ShipManager.reset()
	PointsManager.reset()
	get_tree().paused = not get_tree().paused
	get_tree().change_scene_to_file(SAVES.get_level_path(current_level))
	pass # Replace with function body.


func _on_menu_pressed() -> void:
	ShipManager.reset()
	PointsManager.reset()
	get_tree().paused = not get_tree().paused
	get_tree().change_scene_to_file(menu_path)
	pass # Replace with function body.


func _on_exit_pressed() -> void:
	get_tree().quit()
	pass # Replace with function body.
