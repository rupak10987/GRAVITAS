extends Node2D
class_name Verlet_point
var mass:float
var prev_pos:Vector2 = Vector2.ZERO
var cur_pos:Vector2 = Vector2.ZERO
var acc:Vector2 = Vector2.ZERO
func _init() -> void:
	PointsManager.all_points.append(self)
	return
func setup(p:Vector2):
	print("hola", p)
	prev_pos = p
	cur_pos = p
	return
func add_force(f:Vector2):
	print("hell o ",f)
	acc += f/mass
	return
func update(dt:float):
	var vt:Vector2 = cur_pos - prev_pos
	prev_pos = cur_pos
	cur_pos += vt + 0.5*acc*dt*dt
	return
