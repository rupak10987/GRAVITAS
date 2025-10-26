extends Verlet_point
class_name Enemy_point

var shoot_time:float = 1.2
var last_shoot_time:float = 0
var shoot:bool = false
var owner_planet:Verlet_point = null
var health:float = 100
func set_owener_planet(o_p:Verlet_point):
	owner_planet = o_p
	return
	
func apply_gravity(pointA:Verlet_point, pointB:Verlet_point, G:float):#pointA is self
	#do not care about the pointB it is attracted only to the source planet
	var dir:Vector2
	if pointB.is_resource:
		dir = (pointB._owner.global_position - pointA._owner.global_position).normalized()
	else:
		dir= (owner_planet._owner.global_position - pointA._owner.global_position).normalized()
	var length_sqrd:float =max(dir.length_squared(), 1.0)
	var F:Vector2
	if !pointB.is_enemy:
		F = (dir * G * pointB.mass * pointA.mass ) / length_sqrd #Gm1m2
	else:
		F = (-dir * G * pointB.mass * pointA.mass ) / length_sqrd #Gm1m2
	add_force(F)
	return
	
func collision_detection_response(pointA:Verlet_point,pointB:Verlet_point):#pointA is self
	var dist:float = (pointB._owner.global_position - pointA._owner.global_position).length()
	var should_be_dist = pointB.radius + pointA.radius
	
	var massA_normalized = pointA.mass/(pointA.mass + pointB.mass)
	var massB_normalized = pointB.mass/(pointA.mass + pointB.mass)
	
	if dist < should_be_dist:
		collided = true
		var overlap:float = should_be_dist - dist
		###shipbullet_damage #not  applicable to ship
		if pointB.is_bullet && !pointB.is_enemy_bullet:
			health -= 200
			PointsManager.collision_happened.emit(pointB._owner.global_position,0.5)
			#delete the bullet
			PointsManager.all_points.erase(pointB)
			pointB._owner.queue_free()
			pointB.queue_free()
			return
		var dir:Vector2 = (pointB._owner.global_position - pointA._owner.global_position).normalized()
		if pointB.stationary:
			pointA._owner.global_position -= (overlap)*dir*(massB_normalized)*pointA.collision_dampening_constant
		else:
			pointA._owner.global_position -= (overlap)*dir*(massB_normalized)*pointA.collision_dampening_constant #0.15 is experimental value looks good
			pointB._owner.global_position += (overlap)*dir*(massA_normalized)*pointB.collision_dampening_constant
	return
func update_specific(delta:float):
	if health<=0:
		self._owner.queue_free()
		PointsManager.all_points.erase(self)
		self.queue_free()
	if shoot:
		last_shoot_time += delta
		if last_shoot_time>shoot_time:
			last_shoot_time = 0
			shoot = false
	return
