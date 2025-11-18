extends Node2D
class_name SHIP

var active_ship:Verlet_Ship = null

var fuel:float = 100.0
var ship_health:float = 100.0
var ship_rotation:float = 0
var gun_position:Vector2 =  Vector2(0,0)
var gun_direction:Vector2 = Vector2(0,0)
var gun_del_s:Vector2 = Vector2(0,0)
var closest_planets_distance:float = INF
signal auxilary_thrust(val:float, delta:float)
signal  out_of_range(t:bool)
signal ship_planet_touched(amount:float)
#for score_system_signals
signal resource_collected()
signal enemy_killed()
signal ship_docked()
signal a_planet_claimed()
signal  shake_cam()
var vibration_timer:float = 0
func reset():
	fuel = 100
	ship_health = 100
	return
	
func set_fuel(delta:float, rate:float, generate:bool = true):
	if generate:
		fuel = clamp(fuel + rate, 0, 100) 
	else:
		fuel = clamp(fuel - delta * rate, 0, 100)
func damage_ship(amount:float):
	ship_health -= amount	
	
func add_resource(point:int):
	active_ship.total_resouce_collected = clamp(active_ship.total_resouce_collected+point,0,active_ship.max_resource)
	active_ship.resource = (active_ship.total_resouce_collected*100.0)/active_ship.max_resource
func light_vibration(duration := 200, peak_amplitude := 250):
	if vibration_timer >= 0.3:
		Input.vibrate_handheld(duration,peak_amplitude)
		vibration_timer=0
	return
func oneshot_shockwave_vibration(duration := 200, peak_amplitude := 250, steps := 20):
	var step_time = duration / (steps)  #time for fall
	for i in range(steps):
		var amp = int(((steps-i) / float(steps)) * peak_amplitude)
		Input.vibrate_handheld(step_time, amp)
		await get_tree().create_timer(step_time / 1000.0).timeout
	return
func _process(delta: float) -> void:
	vibration_timer = (vibration_timer + delta) if vibration_timer<0.3 else vibration_timer
	return
