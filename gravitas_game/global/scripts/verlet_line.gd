extends Node2D
class_name Verlet_Line
var pointA:Verlet_point = null
var pointB:Verlet_point = null
var fit_length:float = 1.0
func setup(A:Verlet_point, B:Verlet_point, len:float):
	pointA = A
	pointB = B
	fit_length = len
	return

func update(delta:float):
	var dist:float =  (pointA._owner.global_position - pointB._owner.global_position).length()
	var dir:Vector2 = (pointA._owner.global_position - pointB._owner.global_position).normalized()
	var overlap:float = fit_length - dist
	pointA._owner.global_position += dir*overlap*0.44
	pointB._owner.global_position -= dir*overlap*0.44
	return
