extends Camera2D
@export var reference_point:Node2D = null
@export var distance_point:Node2D = null
var max_safe_distance:float = 100
var prev_zoom = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_safe_distance = (reference_point.global_position - distance_point.global_position).length()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var  distance =  (self.global_position - reference_point.global_position).length()
	var should_be_zoom_amount = clamp((max_safe_distance*0.7)/distance,0.1,1.2)
	var zoom_amount = lerpf(prev_zoom,should_be_zoom_amount,0.008)
	
	self.zoom = Vector2(1,1)*zoom_amount
	prev_zoom = zoom_amount
	pass
