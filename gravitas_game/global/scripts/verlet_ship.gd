extends Node2D
class_name Verlet_Ship
var v_lines:Array = []
var collect_radius:float = 40


func add_line(l:Verlet_Line):
	v_lines.append(l)
	return
func look_for_resouce():
	var closest:Resource_point = null
	var dist:float = 10000.0
	for p in PointsManager.all_points:
		dist = (v_lines[0].pointA._owner.global_position - p._owner.global_position).length()
		if dist<collect_radius:
			p.state = "extracted"
	return
func update(delta:float):
	for line in v_lines:
		line.update(delta)
		line.pointA.update(delta) #update ship pointA
		line.pointB.update(delta) #update ship pointB
	look_for_resouce()
	return
