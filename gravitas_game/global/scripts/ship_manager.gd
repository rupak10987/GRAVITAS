extends Node2D
class_name SHIP

var active_ship:Verlet_Ship = null

var fuel:float = 100.0
var ship_health:float = 100.0
var ship_rotation:float = 0

signal auxilary_thrust(val:float, delta:float)
signal  out_of_range(t:bool)

func set_fuel(delta:float, rate:float, generate:bool = true):
	if generate:
		fuel = clamp(fuel + rate, 0, 100) 
	else:
		fuel = clamp(fuel - delta * rate, 0, 100)
func damage_ship(amount:float):
	ship_health -= amount	
	
func add_resource(point:int):
	active_ship.resource += point
