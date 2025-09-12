extends Node2D
class_name Verlet_point
var mass:float = 1.0
var prev_pos:Vector2 = Vector2.ZERO
var acc:Vector2 = Vector2.ZERO
var radius:float
var m_id:int
var collided:bool = false
var _owner:Node2D
var stationary:bool = false
var pull_constant:float = 100.0
static var id:int = 0
func _init() -> void:
	id+=1
	m_id = id
	PointsManager.all_points.append(self)
	return

func setup(p:Vector2, rad:float, m:float, owner_:Node2D, _stationary:bool, pull_const:float = 100.0):
	prev_pos = p
	radius = rad
	mass = m
	_owner = owner_
	stationary = _stationary
	pull_constant = pull_const
	return
func add_force(f:Vector2):
	acc += f/mass
	return
func apply_gravity(pointA:Verlet_point, pointB:Verlet_point, G:float):
	var dir:Vector2 = (pointB._owner.global_position - pointA._owner.global_position).normalized()
	var length_sqrd:float =max(dir.length_squared(), 1.0)
	var F:Vector2 = (dir * G * pointB.mass * pointA.mass ) / length_sqrd #Gm1m2
	add_force(F)
	return
func collision_detection_response(pointA:Verlet_point,pointB:Verlet_point):
	var dist:float = (pointB._owner.global_position - pointA._owner.global_position).length()
	var should_be_dist = pointB.radius + pointA.radius
	
	var massA_normalized = pointA.mass/(pointA.mass + pointB.mass)
	var massB_normalized = pointB.mass/(pointA.mass + pointB.mass)
	
	if dist < should_be_dist:
		collided = true
		var overlap:float = should_be_dist - dist
		var dir:Vector2 = (pointB._owner.global_position - pointA._owner.global_position).normalized()
		if pointA.stationary:
			pointB._owner.global_position += (overlap)*dir*(massA_normalized)*0.15
		elif pointB.stationary:
			pointA._owner.global_position -= (overlap)*dir*(massB_normalized)*0.15
		else:
			pointA._owner.global_position -= (overlap)*dir*(massB_normalized)*0.15 #0.15 is experimental value looks good
			pointB._owner.global_position += (overlap)*dir*(massA_normalized)*0.15

func update(dt:float):
	if stationary:
		return
	var vt:Vector2 = _owner.global_position - prev_pos
	prev_pos = _owner.global_position
	_owner.global_position += vt + acc*dt*dt
	acc = Vector2.ZERO
	#_owner.global_position = cur_pos
	return
