extends Node2D
class_name SHIP
var active_ship:Verlet_Ship = null
signal auxilary_thrust(val:float)
func add_resource(point:int):
	active_ship.resource += point
