extends Node2D
class_name Verlet_point
var mass:float = 1.0
var prev_pos:Vector2 = Vector2.ZERO
var cur_pos:Vector2 = Vector2.ZERO
var acc:Vector2 = Vector2.ZERO
var radius:float
func _init() -> void:
	PointsManager.all_points.append(self)
	return

func setup(p:Vector2, rad:float, m:float):
	prev_pos = p
	cur_pos = p
	radius = rad
	mass = m
	return
func add_force(f:Vector2):
	acc += f/mass
	return
func update(dt:float):
	var vt:Vector2 = cur_pos - prev_pos
	prev_pos = cur_pos
	cur_pos += vt + 0.5*acc*dt*dt
	#simulate a floor
	if cur_pos.y+radius>700:
		cur_pos.y -= (cur_pos.y + radius) - 700
	acc = Vector2.ZERO
	return
