extends Control
var level_scene = preload("res://local/menu/level_select.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_game_pressed() -> void:
	var level = SAVES.get_unlocked_levels()[-1]#latest unlocked level
	get_tree().change_scene_to_file(level["path"])
	return


func _on_exit_pressed() -> void:
	get_tree().quit()
	return # Replace with function body.


func _on_load_game_pressed() -> void:
	get_tree().change_scene_to_packed(level_scene)
	return # Replace with function body.
