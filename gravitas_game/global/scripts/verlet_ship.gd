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
	
func look_for_resouce():
	PointsManager.resource_dir.clear()
	for p in PointsManager.all_points:
		var dist:float = INF
		if !p.is_resource:
			continue
		
		#for radar	
		var ship_centre:Vector2 = v_balls[0]._owner.global_position 
		var ship_to_resource_dir = p._owner.global_position - ship_centre
		PointsManager.resource_dir.append(ship_to_resource_dir)
		
		for ball in v_balls:
			var cur_dist = (ball._owner.global_position - p._owner.global_position).length()
			if cur_dist<dist:
				dist = cur_dist
		if dist<=collect_radius && !sucking:
			sucking = true
			p.state = "extracted"
			#break
	return
func update(delta:float):
	if sucking:
		suck_time += delta
		if suck_time>= suck_delay:
			sucking = false
			suck_time = 0.0
	
	for line in v_lines:
		line.update(delta)
		#line.pointA.update(delta) #update ship pointA
		#line.pointB.update(delta) #update ship pointB
	look_for_resouce()
	return
