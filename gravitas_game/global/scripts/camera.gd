extends Camera2D
var max_safe_distance:float =250
var prev_zoom = 1
@export var max_shake_strength:float = 20.0
@export var shake_fade:float = 10.0
@export_range(0,0.1,0.001) var smooth_shake:float
var last_shake_time = 0
var shake_strength:float 

func _ready() -> void:
	shake_strength = 0
	ShipManager.ship_planet_touched.connect(light_shake_the_cam)
	ShipManager.shake_cam.connect(shake_the_cam)
	pass # Replace with function body.

func light_shake_the_cam(amount:float=115.0):
	if amount<4:
		return
	ShipManager.light_vibration(20,10)
	shake_strength = clamp(amount-4,0,max_shake_strength)
	return
func shake_the_cam(amount:float=115.0):
	shake_strength = clamp(amount-4,0,max_shake_strength)
	return
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var  distance =  ShipManager.closest_planets_distance
	var should_be_zoom_amount = 1.0*max_safe_distance/distance
	var zoom_amount =clamp(lerpf(prev_zoom,should_be_zoom_amount,0.008),0.8,1.1)
	
	self.zoom = Vector2(1,1)*zoom_amount
	prev_zoom = zoom_amount
	
	#shaking
	last_shake_time = (last_shake_time + delta)
	if last_shake_time>smooth_shake:
		last_shake_time = 0
	
	if shake_strength>0:
		shake_strength = lerpf(shake_strength,0,shake_fade*delta)
		if last_shake_time == 0:
			offset = Vector2(randf_range(-shake_strength,shake_strength),randf_range(-shake_strength,shake_strength))
	pass
