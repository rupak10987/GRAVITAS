extends Node2D
class_name Verlet_Ship
#structures
var v_lines:Array = []
var v_balls:Array = []

#resource collection
var collect_radius:float = 40
var total_resouce_collected:float = 0
var resource:float = 0
var max_resource:float = 20.0

#resource sucking
var suck_delay:float = 0.5
var suck_time:float = 0
var sucking:bool = false

#planet_claim
var time_to_claim:float = 3.0
var claiming_time:float = 0.0
var claiming:bool = false
var claiming_planet:Verlet_point = null

func _init() -> void:
	ShipManager.active_ship = self
	return
	
func add_line(l:Verlet_Line):
	v_lines.append(l)
	if !v_balls.has(l.pointA):
		v_balls.append(l.pointA)
	if !v_balls.has(l.pointB):
		v_balls.append(l.pointB)
	return
	
	
func update_radar():
	PointsManager.resource_dir.clear()
	PointsManager.enemy_dir.clear()
	PointsManager.planet_dir.clear()
	PointsManager.planet_rad.clear()
	for p in PointsManager.all_points:
		var ship_centre:Vector2 = v_balls[0]._owner.global_position
		#resources
		if p.is_resource:
			var ship_to_resource_dir = p._owner.global_position - ship_centre
			PointsManager.resource_dir.append(ship_to_resource_dir)
		#enemies
		if p.is_enemy:
			var ship_to_enemy_dir = p._owner.global_position - ship_centre
			PointsManager.enemy_dir.append(ship_to_enemy_dir)
		if p.is_planet:
			var ship_to_planet_dir = p._owner.global_position - ship_centre
			PointsManager.planet_dir.append(ship_to_planet_dir)
			PointsManager.planet_rad.append(p.radius)
		#end of for radar
	return
func look_for_resouce():
	for p in PointsManager.all_points:
		var dist:float = INF
		if !p.is_resource:
			continue
		for ball in v_balls:
			var cur_dist = (ball._owner.global_position - p._owner.global_position).length()
			if cur_dist<dist:
				dist = cur_dist
		if dist<=collect_radius && !sucking:
			sucking = true
			p.state = "extracted"
			#break
	return

func process_claim():#also keeps track of the distance of the closest planet
	ShipManager.closest_planets_distance = INF
	for p in PointsManager.all_points:
		if !p.is_planet:
			continue
		ShipManager.closest_planets_distance = clamp(min((v_balls[0]._owner.global_position-p._owner.global_position).length()-p.radius,ShipManager.closest_planets_distance),10,10000)
		if p.claimed:
			continue
		var closest_p:Verlet_point = null
		var dist:float = INF
		
		for ball in v_balls:
			var cur_dist = (ball._owner.global_position - p._owner.global_position).length()
			if cur_dist<dist:
				dist = cur_dist
				closest_p = p
		if dist<= v_balls[0].radius + closest_p.radius + 10:
			if claiming_planet==null || claiming_planet.m_id == p.m_id:
				if p.can_be_claimed:
					claiming_planet = p
					claiming = true
					break
		else:
			p.claim_progress = 0
			claiming_planet = null
			claiming = false
			
	return	
	
func update(delta:float):
	if sucking:
		suck_time += delta
		if suck_time>= suck_delay:
			sucking = false
			suck_time = 0.0
			
	if claiming:
		claiming_time += delta
		claiming_planet.claim_progress = (claiming_time*100.0)/time_to_claim
		if claiming_time>=time_to_claim:
			ShipManager.a_planet_claimed.emit()
			claiming_planet.claimed = true
			claiming_time = 0
			claiming_planet = null
			claiming = false
			#print("claimed ",claiming_planet.m_id)
	else:
		if claiming_planet!=null:
			claiming_planet.claim_progress = 0
		claiming_time = 0
		
	
	for line in v_lines:
		line.update(delta)
		#line.pointA.update(delta) #update ship pointA
		#line.pointB.update(delta) #update ship pointB
	look_for_resouce()
	update_radar()
	process_claim()
	return
