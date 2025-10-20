extends Node2D
var ship:Verlet_Ship
@onready var a = $A
@onready var b = $B
@onready var forward = $forward
@onready var resource_amount = $forward/ship_sprite/resource_meter_border/resource_meter
@onready var left_thrust = $A/exhaust
@onready var right_thrust = $B/exhaust
@onready var full_thrust = $forward/ship_sprite/exhaust
@onready var ship_bod = $forward/ship_sprite
@onready var source_effect_mask = $forward/source_dir_mask
@onready var source_effect = $forward/source_dir_mask/effect


@export var ship_mass:float = 1.0
@export var attraction_constant:float = 20.0
@export var main_thrust_power = 100.0
@export var rotational_thrust_power = 100.0
@export var collision_damper = 0.10
@export  var fuel_drain_rate:float = 0.1
@export var origin:Node2D = null
@export var mother_ship:Sprite2D = null
@export var max_resource_capacity:float = 20.0
@export var suck_time_per_resource:float = 0.5

var max_distance_from_mother:float

var pointA:Verlet_point
var pointB:Verlet_point
var pointC:Verlet_point

#line1 ab, line2 bc, line3 ca
var line1:Verlet_Line
var line2:Verlet_Line
var line3:Verlet_Line

var ship_rotation:float
#fancy effects

func _ready() -> void:
	max_distance_from_mother = (mother_ship.get_node("range_radius").global_position - mother_ship.global_position).length()
	#var prev_pos =forward.global_position - (initial_dir.global_position- forward.global_position).normalized()*initial_vel
	ShipManager.auxilary_thrust.connect(process_auxilary_thrust)
	ship = Verlet_Ship.new()
	##skeleton construction
	pointA = Verlet_point.new()
	pointA.setup(a.global_position,15,ship_mass/3.5,a,false,attraction_constant,collision_damper,false,true) 
	pointB = Verlet_point.new()
	pointB.setup(b.global_position,15,ship_mass/3.5,b,false,attraction_constant,collision_damper,false,true)
	pointC = Verlet_point.new()
	pointC.setup(forward.global_position,15,ship_mass/3,forward,false,attraction_constant,collision_damper,false,true)
	
	line1 = Verlet_Line.new()
	line1.setup(pointA,pointB,60)
	line2 = Verlet_Line.new()
	line2.setup(pointB,pointC,60)
	line3 = Verlet_Line.new()
	line3.setup(pointC,pointA,60)
	
	ship.add_line(line1)
	ship.add_line(line2)
	ship.add_line(line3)
	ship.max_resource = max_resource_capacity
	ship.suck_delay = suck_time_per_resource
	initial_thrust_for_orbit()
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
	
func get_ship_drift_direction():
	var prev_pos = (pointA.prev_pos + pointB.prev_pos + pointC.prev_pos)/3.0
	var cur_pos = (a.global_position + b.global_position + forward.global_position)/3.0
	var drift_dir = (cur_pos - prev_pos).normalized()
	return drift_dir

func get_mother_ship_dir():
	var cur_pos = (a.global_position + b.global_position + forward.global_position)/3.0
	var mother_ship_dir = (mother_ship.global_position - cur_pos).normalized()
	return mother_ship_dir

func calculate_distance_from_mother():
	var cur_pos = (a.global_position + b.global_position + forward.global_position)/3.0
	var distance_from_mother = (cur_pos - mother_ship.global_position).length()
	if distance_from_mother >= max_distance_from_mother:
		ShipManager.out_of_range.emit(true)
	else:
		ShipManager.out_of_range.emit(false)
	return
#func _draw():
	#for l in ship.v_lines:
		#draw_circle(l.pointA._owner.global_position,l.pointA.radius,Color.RED,false,2)
		#draw_circle(l.pointB._owner.global_position,l.pointB.radius,Color.RED,false,2)
		#draw_line(l.pointA._owner.global_position,l.pointB._owner.global_position,Color.RED,2)
	#return
	
func process_input(delta):
	left_thrust.visible = false
	right_thrust.visible = false
	full_thrust.visible = false
	if ShipManager.fuel < 1.0 || ShipManager.ship_health <= 0:
			return
	if Input.is_action_pressed("shoot"):
		pointA.add_force(get_ship_forward()*(-5))
		pointB.add_force(get_ship_forward()*(-5))
		pointC.add_force(get_ship_forward()*(-5))
		
	if Input.is_action_pressed("full_thrust"):
		pointC.add_force(get_ship_forward()*main_thrust_power) #15
		full_thrust.visible = true
		ShipManager.set_fuel(delta,fuel_drain_rate,false)
		
	if Input.is_action_pressed("right_thrust"):#if thrust on right ship rotates in anticlockwise
		pointC.add_force(get_ship_right_angle_vector("ANTICLOCK")*rotational_thrust_power) #1.5
		pointA.add_force(get_rotational_thrus_dir(Vector2.LEFT)*(rotational_thrust_power/20)) #0.1
		left_thrust.visible = true
		ShipManager.set_fuel(delta,fuel_drain_rate*0.1,false)
		
	if Input.is_action_pressed("left_thrust"):#if thrust on left ship rotates in clockwise
		pointC.add_force(get_ship_right_angle_vector("CLOCK")*rotational_thrust_power)
		pointB.add_force(get_rotational_thrus_dir(Vector2.RIGHT)*(rotational_thrust_power/20))
		right_thrust.visible = true
		ShipManager.set_fuel(delta,fuel_drain_rate*0.1,false)
	return
	
func process_auxilary_thrust(val:float, delta:float):
	#left_thrust.visible = false
	#right_thrust.visible = false
	if ShipManager.fuel < 1.0 || ShipManager.ship_health <= 0:
			return
	if val>0:
		pointC.add_force(get_ship_right_angle_vector("ANTICLOCK")*rotational_thrust_power) #*val
		pointA.add_force(get_rotational_thrus_dir(Vector2.LEFT)*(rotational_thrust_power/20)) #*val
		left_thrust.visible = true
		ShipManager.set_fuel(delta,fuel_drain_rate*0.1,false)
	elif val<0:
		pointC.add_force(get_ship_right_angle_vector("CLOCK")*rotational_thrust_power) #*(-val)
		pointB.add_force(get_rotational_thrus_dir(Vector2.RIGHT)*(rotational_thrust_power/20))#*(-val)c
		right_thrust.visible = true
		ShipManager.set_fuel(delta,fuel_drain_rate*0.1,false)
	return	
	
func _physics_process(delta: float) -> void:
	ship.update(delta)
	return	

func initial_thrust_for_orbit():
	var cur_pos = (a.global_position + b.global_position + forward.global_position)/3.0
	var source_dir = (cur_pos - origin.global_position).normalized()
	var right_dir = Vector2(source_dir.y,source_dir.x)
	pointA.add_force(right_dir*3200)
	pointB.add_force(right_dir*3200)
	pointC.add_force(right_dir*3200)
	return
	
func _process(delta: float) -> void:
	process_input(delta)
	ship_bod.global_rotation = get_ship_rot() + PI/2
	
	ShipManager.ship_rotation = get_ship_rot() + PI/2
	ShipManager.gun_position = forward.global_position + get_ship_forward()*30 
	ShipManager.gun_direction = get_ship_forward()
	
	left_thrust.global_rotation = get_ship_rot() + PI/2
	right_thrust.global_rotation = get_ship_rot() + PI/2
	source_effect_mask.global_rotation = get_mother_ship_dir().angle()
	source_effect.global_rotation = -get_mother_ship_dir().angle()
	
	resource_amount.value = ship.resource
	calculate_distance_from_mother()
	#queue_redraw()
	return
