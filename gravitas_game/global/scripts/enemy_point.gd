extends Verlet_point
class_name Enemy_point

var shoot_time:float = 2
var last_shoot_time:float = 0
var shoot:bool = false
var owner_planet:Verlet_point = null
var health:float = 100
func set_owener_planet(o_p:Verlet_point):
	owner_planet = o_p
	return
	
func apply_gravity(pointA:Verlet_point, pointB:Verlet_point, G:float):#pointA is self
	#attracted_towards the ship
	if pointB.is_ship:
		var ship_dir:Vector2 = pointB._owner.global_position - pointA._owner.global_position
		var length = ship_dir.length()
		var F:Vector2 = (ship_dir.normalized()*G * 3000 * pointA.mass * pointB.mass)/length
		add_force(F)
	
	#hugs the ground
	var dir:Vector2 = owner_planet._owner.global_position - pointA._owner.global_position
	var should_be_distance:float = owner_planet.radius +  pointA.radius
	var  dist:float = dir.length()
	var del_s:float = dist - should_be_distance
	pointA._owner.global_position += del_s*dir.normalized()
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
		ShipManager.oneshot_shockwave_vibration(20,10)
		ShipManager.enemy_killed.emit()
		owner_planet._owner.explode_ground_enemy(_owner.global_position)
		self._owner.queue_free()
		PointsManager.all_points.erase(self)
		self.queue_free()
	if shoot:
		last_shoot_time += delta
		if last_shoot_time>shoot_time:
			last_shoot_time = 0
			shoot = false
	return
