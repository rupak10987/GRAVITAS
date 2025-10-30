extends Control
@onready var grid = $levels
var level_button_scene = preload("res://local/menu/level_button.tscn")
var main_menu_scene = "res://local/menu/main_menu.tscn"
@onready var back_button = $back
func _ready() -> void:
	populate_levels()
	return

func populate_levels():
	# Get all levels from save data
	var levels = SAVES.save_data["levels"]
	for child in grid.get_children():
		child.queue_free()
	var total = 2#len(levels)
	var Xoffset = 0
	var Yoffset = 0
	if total<3:	
		Yoffset = -50
		Xoffset = -int(total)*50
	else:
		Yoffset = -(ceil(total/3.0)/2.0)*100
		Xoffset = -150
	back_button.position = Vector2(-25,Yoffset-100)
	var h_count = 0
	for level_id in levels.keys():
		var level = levels[level_id]
		var button = level_button_scene.instantiate()
		grid.add_child(button)
		button.position = Vector2(Xoffset,Yoffset)
		Xoffset = Xoffset + 100
		h_count += 1
		if h_count >= 3:
			Xoffset = -150
			Yoffset+=100
			h_count = 0
		button.set_level_data(int(level_id), level["highest_score"],!level["unlocked"])
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(main_menu_scene)
	return # Replace with function body.
