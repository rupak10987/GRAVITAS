extends Node2D
class_name Verlet_point

var mass:float = 1.0
var prev_pos:Vector2 = Vector2.ZERO
var acc:Vector2 = Vector2.ZERO
var radius:float
var collided:bool = false
var pull_constant:float = 100.0
var collision_dampening_constant:float = 1.0

var m_id:int
var _owner:Node2D

var stationary:bool = false
var is_planet:bool = false
var is_resource:bool = false
var is_ship:bool = false
var is_ship_forward = false
var is_bullet:bool = false
var is_enemy_bullet:bool = false ###enemy to enemy not triggered
var is_enemy:bool   = false
var state:String = ""
static var id:int = 0

#ship_damage properties
const damage_threshold:float = 4.0
const damage_time:float = 0.07
var damage_timer:float = 0

#bullet_properties
var bullet_dead_time:float = 2
var bullet_life_time:float = 0.0

#planet_properties
var can_be_claimed:bool = true
var claimed:bool = false
var claim_progress:float = 0.0

func _init() -> void:
	id+=1
	m_id = id
	PointsManager.all_points.append(self)
	return

func setup(p:Vector2, rad:float, m:float, owner_:Node2D, _stationary:bool, pull_const:float = 100.0, collison_damper:float = 0.15,_is_resource:bool = false,_is_ship:bool = false):
	prev_pos = p
	radius = rad
	mass = m
	_owner = owner_
	stationary = _stationary
	pull_constant = pull_const
	collision_dampening_constant = collison_damper
	is_resource = _is_resource
	is_ship = _is_ship
	return

func add_force(f:Vector2):
	acc += f/mass
	return
func apply_gravity(pointA:Verlet_point, pointB:Verlet_point, G:float): #pointA is self
	if pointB.is_resource || pointB.is_enemy:
		#no  other component will be attracted to resource or enemies.
		return
	if pointA.is_enemy || pointB.is_enemy:
		#enemy not attracted towards planets
		return
	var dir:Vector2 = (pointB._owner.global_position - pointA._owner.global_position).normalized()
	var length_sqrd:float =(pointB._owner.global_position - pointA._owner.global_position).length()
	var F:Vector2 = (dir * G*300 * pointB.mass * pointA.mass ) / length_sqrd #Gm1m2/d^2
	add_force(F)
	return
func collision_detection_response(pointA:Verlet_point,pointB:Verlet_point): #pointA is self
	if pointA.is_ship && pointB.is_ship:
		#self collision might happen due to physics properties, for now ignoring that
		return
	if pointB.is_resource || pointA.is_resource:
		return
	var dist:float = (pointB._owner.global_position - pointA._owner.global_position).length()
	var should_be_dist = pointB.radius + pointA.radius
	
	var massA_normalized = pointA.mass/(pointA.mass + pointB.mass)
	var massB_normalized = pointB.mass/(pointA.mass + pointB.mass)
	
	if dist < should_be_dist:
		collided = true
		var overlap:float = should_be_dist - dist
		#for vibration when landed on planet
		if pointA.is_ship && pointB.is_planet:
			ShipManager.ship_planet_touched.emit(overlap)
		elif pointB.is_ship &&  pointA.is_planet:
			ShipManager.ship_planet_touched.emit(overlap)
			
		###shipbullet_damage #not  applicable to ship	
		if pointA.is_bullet:
			PointsManager.collision_happened.emit(pointA._owner.global_position,0.5)
			#delete the bullet
			PointsManager.all_points.erase(pointA)
			pointA._owner.queue_free()
			pointA.queue_free()
			return
			#do some damage code
		###Ship Damage Codes no applicable to ships own bullet
		if pointA.is_ship && damage_timer == 0:
			if pointB.is_bullet && !pointB.is_enemy_bullet:
				return
			if overlap>=damage_threshold:
				#determine collision point here
				if pointA.is_ship:
					PointsManager.collision_happened.emit(pointA._owner.global_position,clamp(overlap*2.0/10.0,0.1,1))
				elif pointB.is_ship:
					PointsManager.collision_happened.emit(pointB._owner.global_position,clamp(overlap*2.0/10.0,0.1,1))
				damage_timer += 0.001
				ShipManager.damage_ship(overlap/2.0)
				
		var dir:Vector2 = (pointB._owner.global_position - pointA._owner.global_position).normalized()
		if pointA.stationary:
			pointB._owner.global_position += (overlap)*dir*(massA_normalized)*pointB.collision_dampening_constant
		elif pointB.stationary:
			pointA._owner.global_position -= (overlap)*dir*(massB_normalized)*pointA.collision_dampening_constant
		else:
			if pointB.is_enemy:
				pointB._owner.global_position += (overlap)*dir#*(massA_normalized)*pointB.collision_dampening_constant
			else:
				pointA._owner.global_position -= (overlap)*dir*(massB_normalized)*pointA.collision_dampening_constant #0.15 is experimental value looks good
				pointB._owner.global_position += (overlap)*dir*(massA_normalized)*pointB.collision_dampening_constant
	
func update(dt:float):
	if stationary:
		_owner.rotate((1/mass)*dt)
		return
	if _owner == null:
		acc = Vector2.ZERO
		return
	if !is_resource && !is_ship && !is_enemy:
		_owner.rotate((1/mass)*dt)
	var vt:Vector2 = _owner.global_position - prev_pos
	
	##a maximum velocity for the ship
	#if is_ship && vt.length()>10:
		#vt = vt.normalized()*10
		
	prev_pos = _owner.global_position
	_owner.global_position += vt + acc*dt*dt
	acc = Vector2.ZERO
	
	if is_ship_forward:
		ShipManager.gun_del_s =  vt + acc*dt*dt #storing so the bullet can inherit ships initial vel
		
	#type specifi updates
	handle_damage_timer(dt)
	bullet_timer(dt)
	return

func handle_damage_timer(delta):
	if damage_timer<damage_time:
		if damage_timer>0:
			damage_timer += delta
			return
	damage_timer = 0	
	return

func bullet_timer(delta:float):
	if !is_bullet:
		return
	bullet_life_time += delta
	if bullet_life_time >= bullet_dead_time:
		self._owner.queue_free()
		PointsManager.all_points.erase(self)
		self.queue_free()
	return
