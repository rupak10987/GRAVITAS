extends Node2D
var ship:Verlet_Ship
@onready var a = $A
@onready var b = $B
@onready var forward = $forward

@onready var left_thrust = $A/exhaust
@onready var right_thrust = $B/exhaust
@onready var full_thrust = $forward/ship_sprite/exhaust
@onready var ship_bod = $forward/ship_sprite

#line1 ab, line2 bc, line3 ca
var pointA:Verlet_point
var pointB:Verlet_point
var pointC:Verlet_point


var line1:Verlet_Line
var line2:Verlet_Line
var line3:Verlet_Line

var ship_rotation:float

func _ready() -> void:
	ship = Verlet_Ship.new()
	##skeleton construction
	pointA = Verlet_point.new()
	pointA.setup(a.global_position,15,0.5,a,false,20.0) #mass 0.01 standard
	pointB = Verlet_point.new()
	pointB.setup(b.global_position,15,0.5,b,false,20.0)
	pointC = Verlet_point.new()
	pointC.setup(forward.global_position,15,0.5,forward,false,20.0)
	
	line1 = Verlet_Line.new()
	line1.setup(pointA,pointB,40)
	line2 = Verlet_Line.new()
	line2.setup(pointB,pointC,40)
	line3 = Verlet_Line.new()
	line3.setup(pointC,pointA,40)
	
	ship.add_line(line1)
	ship.add_line(line2)
	ship.add_line(line3)
	return

func get_ship_forward() ->Vector2:
	var base_mid = (a.global_position + b.global_position) / 2.0
	return (forward.global_position - base_mid).normalized()
func get_ship_right_angle_vector(dir:String) ->Vector2:
	var base_mid = (a.global_position + b.global_position) / 2.0
	var f:Vector2 = forward.global_position - base_mid
	match dir:
		"CLOCK":
			return Vector2(f.y,-f.x).normalized()
		"ANTICLOCK":
			return Vector2(-f.y,f.x).normalized()
	return Vector2(0,0)
func get_ship_rot():
	return get_ship_forward().angle()
func get_rotational_thrus_dir(dir:Vector2):
	match dir:
		Vector2.RIGHT:
			return (forward.global_position - a.global_position).normalized()
		Vector2.LEFT:
			return (forward.global_position - b.global_position).normalized()
	return	
func _draw():
	for l in ship.v_lines:
		draw_circle(l.pointA._owner.global_position,l.pointA.radius,Color.RED,false,2)
		draw_circle(l.pointB._owner.global_position,l.pointB.radius,Color.RED,false,2)
		draw_line(l.pointA._owner.global_position,l.pointB._owner.global_position,Color.RED,2)
	return
func process_input():
	left_thrust.visible = false
	right_thrust.visible = false
	full_thrust.visible = false
	if Input.is_action_pressed("full_thrust"):
		pointC.add_force(get_ship_forward()*150) #15
		full_thrust.visible = true
	if Input.is_action_pressed("right_thrust"):#if thrust on right ship rotates in anticlockwise
		pointC.add_force(get_ship_right_angle_vector("ANTICLOCK")*100) #1.5
		pointA.add_force(get_rotational_thrus_dir(Vector2.LEFT)*30) #0.1
		left_thrust.visible = true
	if Input.is_action_pressed("left_thrust"):#if thrust on left ship rotates in clockwise
		pointC.add_force(get_ship_right_angle_vector("CLOCK")*100)
		pointB.add_force(get_rotational_thrus_dir(Vector2.RIGHT)*30)
		right_thrust.visible = true

	return	
func _process(delta: float) -> void:
	process_input()
	ship.update(delta)
	ship_bod.global_rotation = get_ship_rot() + PI/2
	left_thrust.global_rotation = get_ship_rot() + PI/2
	right_thrust.global_rotation = get_ship_rot() + PI/2
	queue_redraw()
	return
