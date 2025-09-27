extends Control

@onready var joystick_base = $JoystickBase
@onready var joystick_knob = $JoystickKnob

@export var knob_normal_texture:Texture2D = null
@export var knob_pressed_texture:Texture2D = null

@export var knob_radius = 120.0 # max movement in pixels
var input_value = 0.0 # normalized joystick value (-1 to 1)
var dragging = false

var center := Vector2.ZERO
@export var return_speed = 8.0 # how fast knob springs back (higher = faster)

func _ready():
	center = joystick_base.global_position + joystick_base.size / 2
	joystick_knob.texture = knob_normal_texture
	
func _input(event:InputEvent):
	if event is InputEventScreenTouch or event is InputEventScreenDrag:
		if event.is_pressed():
			# check if touch is inside joystick base
			if joystick_base.get_global_rect().has_point(event.position):
				dragging = true
		elif event is InputEventScreenTouch and not event.pressed:
			joystick_knob.texture = knob_normal_texture
			dragging = false
		if dragging:# and event is InputEventScreenDrag:
			joystick_knob.texture = knob_pressed_texture
			update_knob(event.position)

func update_knob(pos: Vector2):
	var offset = pos - center
	# lock movement only to X-axis
	offset.y = 0
	# clamp within knob_radius
	if offset.length() > knob_radius:
		offset = offset.normalized() * knob_radius

	joystick_knob.global_position = center + offset - joystick_knob.size / 2
	input_value = offset.x / knob_radius

func _process(delta: float) -> void:
	if not dragging:
		# Smooth return to center
		var knob_pos = joystick_knob.global_position + joystick_knob.size / 2
		knob_pos = knob_pos.lerp(center, return_speed * delta)

		joystick_knob.global_position = knob_pos - joystick_knob.size / 2
		# Update input_value as it moves back
		var offset = knob_pos - center
		input_value = 0.0 #offset.x / knob_radius
	ShipManager.auxilary_thrust.emit(input_value,delta)
