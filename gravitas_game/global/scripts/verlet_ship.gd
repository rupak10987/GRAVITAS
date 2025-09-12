extends Node2D
class_name Verlet_Ship
var v_lines:Array = []


func add_line(l:Verlet_Line):
	v_lines.append(l)
	return

func update(delta:float):
	for line in v_lines:
		line.update(delta)
		line.pointA.update(delta)
		line.pointB.update(delta)
		
	return
