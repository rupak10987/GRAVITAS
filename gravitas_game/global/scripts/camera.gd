extends Camera2D
var max_safe_distance:float =250
var prev_zoom = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var  distance =  ShipManager.closest_planets_distance
	var should_be_zoom_amount = 1.0*max_safe_distance/distance
	var zoom_amount =clamp(lerpf(prev_zoom,should_be_zoom_amount,0.008),0.8,1.1)
	
	self.zoom = Vector2(1,1)*zoom_amount
	prev_zoom = zoom_amount
	pass
