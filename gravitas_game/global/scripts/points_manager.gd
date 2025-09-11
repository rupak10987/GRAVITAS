extends Node2D
class_name POINTS
var all_points:Array = []

func calculate_gravity_and_collision():
	for p1 in all_points:
		for p2 in all_points:
			if p1.m_id== p2.m_id:
				continue
			p1.collision_detection_response(p1,p2)
			p1.apply_gravity(p1,p2, 100.0)
			
