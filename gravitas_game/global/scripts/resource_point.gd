extends Verlet_point
class_name Resource_point
var owner_planet:Verlet_point = null
var extraction_timer:float = 1.0

var alive_time:float = 0
var max_alive_time:float = 3

func setup(p:Vector2, rad:float, m:float, owner_:Node2D, _stationary:bool, pull_const:float = 100.0, collison_damper:float = 0.15,_is_resource:bool = false,_is_ship:bool = false, _state:String = "caged"):
	prev_pos = p
	radius = rad
	mass = m
	_owner = owner_
	stationary = _stationary
	pull_constant = pull_const
	collision_dampening_constant = collison_damper
	is_resource = _is_resource
	state = _state
	is_ship = _is_ship
	PointsManager.resources_added.emit()
	return
func set_owener_planet(o_p:Verlet_point):
	owner_planet = o_p
	return
func apply_gravity(pointA:Verlet_point, pointB:Verlet_point, G:float):#pointA is self this function also works for alive time
	if !pointB.is_resource && !pointB.is_ship:
		return
	match state:
		"caged":
			if pointB.is_resource && (pointA.owner_planet == pointB.owner_planet):
				if pointB.state == "caged":
					var dir:Vector2 = (pointB._owner.global_position - pointA._owner.global_position).normalized()
					var length_sqrd:float =max(dir.length_squared(), 1.0)
					var F:Vector2 = (-dir * (G*1 )* pointB.mass * pointA.mass ) / length_sqrd #Gm1m2
					add_force(F)
					#return
		#"extracted":
	#attracted to ship regardless of the state
	if pointB.is_ship:
		var dir:Vector2 = (pointB._owner.global_position - pointA._owner.global_position).normalized()
		var length_sqrd:float =max(dir.length_squared(), 1.0)
		var F:Vector2 = (dir * G * pointB.mass *10.0 ) / length_sqrd #Gm1m2* pointA.mass
		add_force(F)
	return	
func collision_detection_response(pointA:Verlet_point,pointB:Verlet_point):#pointA is self
	match state:
		"caged":
				var distance_from_owner_planet = (pointA._owner.global_position - owner_planet._owner.global_position).length()
				var should_be_dist = owner_planet.radius - pointA.radius
				if distance_from_owner_planet >= should_be_dist:
					var overlap:float = distance_from_owner_planet-should_be_dist
					var dir:Vector2 = (pointA._owner.global_position - owner_planet._owner.global_position).normalized()
					pointA._owner.global_position -= (overlap)* dir #* 0.5
		"extracted":
			
			var dist:float = (pointB._owner.global_position - pointA._owner.global_position).length()
			var should_be_dist = pointB.radius + pointA.radius
			if dist < should_be_dist:
				if pointB.is_ship:
					ShipManager.set_fuel(1.0,3,true)
					ShipManager.add_resource(1)
					ShipManager.resource_collected.emit()
					state = "sucked"
					pointA._owner.queue_free()
					PointsManager.all_points.erase(pointA)
					pointA.queue_free()
				# implement what happens when colidded with other planets and moons
	return
func update_specific(delta:float):
	if state=="extracted":
		alive_time += delta
		if alive_time>max_alive_time:
			state = "vanished"
			self._owner.queue_free()
			PointsManager.all_points.erase(self)
			self.queue_free()
	return
