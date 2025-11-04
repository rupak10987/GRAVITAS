extends Control
@onready var grid = $levels
var level_button_scene = preload("res://local/menu/level_button.tscn")
var main_menu_scene = "res://local/menu/main_menu.tscn"
@onready var select_leve_txt = $select_level
@onready var back_button = $back
@export var button_diameter:float = 100
func _ready() -> void:
	populate_levels()
	return

func populate_levels():
	# Get all levels from save data
	var levels = SAVES.save_data["levels"]
	for child in grid.get_children():
		child.queue_free()
	var total =len(levels)
	var Xoffset = 0
	var Yoffset = 0
	if total<3:	
		Yoffset = -button_diameter/2
		Xoffset = -int(total)*button_diameter/2
	else:
		Yoffset = -(ceil(total/3.0)/2.0)*button_diameter
		Xoffset = (-3/2.0)*button_diameter
	back_button.position = Vector2(-25,Yoffset-200)
	select_leve_txt.position = Vector2(-select_leve_txt.size.x/2.0,Yoffset-100)
	var h_count = 0
	for level_id in levels.keys():
		var level = levels[level_id]
		var button = level_button_scene.instantiate()
		grid.add_child(button)
		button.position = Vector2(Xoffset,Yoffset)
		Xoffset = Xoffset + button_diameter
		h_count += 1
		if h_count >= 3:
			Xoffset = (-3/2.0)*button_diameter
			Yoffset+=button_diameter
			h_count = 0
		button.set_level_data(int(level_id), level["highest_score"],!level["unlocked"])
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(main_menu_scene)
	return # Replace with function body.
