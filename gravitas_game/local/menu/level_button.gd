extends TouchScreenButton
@onready var num = $level_number
@onready var h_score = $h_score
@onready var moon = $moon
@onready var center = $center
var theta:float = 0
var rad_of_moon = 45
var path = ""
var rng = RandomNumberGenerator.new()
var disabled = true

var locked_texture = preload("res://assets/level_bkg.png")
var unlocked_texture = preload("res://assets/level_bkg_pressed.png")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	theta = randf_range(0,2*PI)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if theta>= 2*PI:
		theta = 0
	moon.position = center.position + Vector2(rad_of_moon*cos(theta),rad_of_moon*sin(theta))
	theta += delta*2
	pass

func set_level_data(id:int, score:int, _disabled:bool):
	num.text = str(id)
	h_score.text = str(score)
	path = SAVES.get_level_path(str(id))
	disabled = _disabled
	if disabled:
		texture_normal = locked_texture
		h_score.visible = false
	else:
		texture_normal = unlocked_texture
		h_score.visible = true
	return

func _on_pressed() -> void:
	if !disabled:
		get_tree().change_scene_to_file(path)
	pass
