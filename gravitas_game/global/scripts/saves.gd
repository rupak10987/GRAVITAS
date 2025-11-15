extends Node
var save_path := "user://save.json"
var save_data := {
"levels": {
	"1": {
		"path": "res://local/levels/level1.tscn",
		"name": "Beginning",
		"unlocked": true,
		"highest_score": 100
		},
	"2": {
		"path": "res://local/levels/level2.tscn",
		"name": "Void",
		"unlocked": false,
		"highest_score": 0
		},
	"3": {
		"path": "res://local/levels/level3.tscn",
		"name": "Void",
		"unlocked": false,
		"highest_score": 0
		},
	}
}
func _ready():
	load_save()
	return
func load_save():
	DirAccess.remove_absolute(save_path)
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		var data = JSON.parse_string(file.get_as_text())
		if typeof(data) == TYPE_DICTIONARY:
			for key in save_data.keys():
				if not data.has(key):
					data[key] = save_data[key]
			save_data = data
		else:
			_initialize_save()
	else:
		_initialize_save()

func _initialize_save():
	save()
	
func save():
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_string(JSON.stringify(save_data, "\t"))	
# --- ACCESS HELPERS ---
func get_unlocked_levels() -> Array:
	var unlocked := []
	for level_id in save_data["levels"]:
		if save_data["levels"][level_id]["unlocked"]:
			unlocked.append(save_data["levels"][level_id])
	return unlocked

func unlock_level(level_id: String):
	if save_data["levels"].has(level_id):
		save_data["levels"][level_id]["unlocked"] = true
		save()

func get_level_name(level_id: String) -> String:
	return save_data["levels"][level_id]["name"]

func get_level_path(level_id: String) -> String:
	return save_data["levels"][level_id]["path"]

func update_highest_score(level_id: String, new_score: int):
	if save_data["levels"].has(level_id):
		var level = save_data["levels"][level_id]
		if new_score > level["highest_score"]:
			level["highest_score"] = new_score
			save()
