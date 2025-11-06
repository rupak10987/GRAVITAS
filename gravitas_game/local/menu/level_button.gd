extends TouchScreenButton
@onready var num = $level_number
@onready var h_score = $h_score
@onready var rocket_orbit = $rocket
@onready var center = $center
var theta:float = 0
@export var rad_of_moon = 250

var path = ""
var rng = RandomNumberGenerator.new()
var disabled = true

var color_locked = Color.DIM_GRAY
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	theta = randf_range(0,2*PI)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if theta>= 2*PI:
		theta = 0
	rocket_orbit.position = center.position + Vector2(rad_of_moon*cos(theta),rad_of_moon*sin(theta))
	rocket_orbit.rotation = (center.position - rocket_orbit.position).angle()
	theta += delta*2
	pass

func set_level_data(id:int, score:int, _disabled:bool):
	num.text = str(id)
	h_score.text = str(score)
	path = SAVES.get_level_path(str(id))
	disabled = _disabled
	if disabled:
		modulate = color_locked
		rocket_orbit.get_node("trail").set_trail_gradient_color(color_locked)
		h_score.visible = false
	else:
		h_score.visible = true
	return

func _on_pressed() -> void:
	if !disabled:
		get_tree().change_scene_to_file(path)
	pass
