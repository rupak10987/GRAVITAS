extends Node2D
class_name POINTS
signal resources_added
signal collision_happened(g_position:Vector2, scale_normalized:float)
signal enemy_explosion(enemy_pos:Vector2) #explosing on a position relative to _parent
var all_points:Array = []
var resource_dir:Array = []
var enemy_dir:Array = []
var planet_dir:Array = []
var planet_rad:Array = []
func reset():
	all_points.clear()
	resource_dir.clear()
	return
func calculate_gravity_and_collision(delta:float):
	for p1 in all_points:
		if p1.has_method("update_specific"): #for resources
			p1.update_specific(delta)
		for p2 in all_points:
			if p1.m_id== p2.m_id:
				continue
			p1.collision_detection_response(p1,p2)
			var min_pull_const = min(p1.pull_constant,p2.pull_constant) #reduced pull constant for ship points
			p1.apply_gravity(p1,p2, min_pull_const)
		p1.update(delta)
			
