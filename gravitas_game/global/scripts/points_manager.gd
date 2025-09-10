extends Node2D
class_name POINTS
var all_points:Array = []
func print_all():
	for f in all_points:
		print("->",f.cur_pos)
