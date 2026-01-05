extends Line2D
const e:float = 2.718
var point_queue:Array = []
var phase_queue:Array = []
var dir_queue:Array = []
var damp_queue:Array = []
var dampening_peaked:Array = []
enum THRUST {LEFT, RIGHT}
@export var Which_Thrust: THRUST
var phase = 0
@export var zagg_vary_on_velocity:bool = false
@export var max_length = 200
@export var trail_color:Color = Color.WHITE
@export var heat_color:Color = Color.WHITE
@export var zagged_trail:bool = false
@export var zagg_wavelength:int = 100
@export var zagg_amplitude:int = 100
@export var phase_diff:int = 0
var rng = RandomNumberGenerator.new()
var random_increase := 0.5
var target_exhaust_dir:Vector2
var exhaust_dir:Vector2
var random_timer:= 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	phase = phase_diff
	pass # Replace with function body.

func set_trail_color(color:Color):
	default_color = color
func set_trail_gradient_color(color:Color):
	gradient.set_color(0,color)
	
func process_thrust_trail_property(delta:float, smooth:float=0.75, force:float = 1.0):
	random_timer += delta
	random_increase = max(random_increase - delta*0.1, 0.25)
	damp_queue.push_front(0)
	dampening_peaked.push_front(false)
	if random_timer>0.01:
		random_timer = 0.0
		target_exhaust_dir = -force * ShipManager.gun_direction.normalized() + Vector2(rng.randf_range(-random_increase, random_increase),rng.randf_range(-random_increase, random_increase))#0.75
	exhaust_dir = lerp(exhaust_dir,target_exhaust_dir,smooth)	
	return	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var pos = get_parent().global_position
	phase = (phase+1)%zagg_wavelength
	
	if Input.is_action_pressed("left_thrust") && Which_Thrust == THRUST.LEFT:
		process_thrust_trail_property(delta,0.25,0.5)
	elif Input.is_action_pressed("right_thrust") && Which_Thrust == THRUST.RIGHT:
		process_thrust_trail_property(delta,0.25,0.5)
	elif Input.is_action_pressed("full_thrust"):
		process_thrust_trail_property(delta,0.70,1.1)
	else:
		random_increase = 0.5
		dampening_peaked.push_front(true)
		damp_queue.push_front(-1.0)
		exhaust_dir = Vector2.ZERO
	
	dir_queue.push_front(exhaust_dir)
	phase_queue.push_front(phase)
	point_queue.push_front(pos)
	if point_queue.size() > max_length:
		dampening_peaked.pop_back()
		damp_queue.pop_back()
		dir_queue.pop_back()
		point_queue.pop_back()
		phase_queue.pop_back()
	clear_points()	
	
	for i in range(point_queue.size()):
		if damp_queue[i] > -1:
			if dampening_peaked[i]:
				damp_queue[i] -= delta *100
			elif damp_queue[i] <=25 && !dampening_peaked[i]:
				damp_queue[i] += delta *350
				if damp_queue[i]>25:
					dampening_peaked[i] = true
		if !zagged_trail:
			add_point(point_queue[i])
			continue
		if i==0: 
			add_point(point_queue[i])
			continue
		var multiplier = sin(phase_queue[i]*2.0*PI/zagg_wavelength)	
		var dir:Vector2 = (point_queue[i] - point_queue[i-1])
		var dir_right = Vector2(-dir.y, dir.x).normalized()
		if dir_right == Vector2(0,0):
			continue
		var new_point:Vector2
		if zagg_vary_on_velocity:
			new_point = point_queue[i] + dir_right*multiplier*zagg_amplitude*(i)*dir.length()/max_length + (damp_queue[i]*dir_queue[i])
		else:
			new_point = point_queue[i] + dir_right*multiplier*zagg_amplitude*(i)/max_length
		add_point(new_point)
	update_gradient_color()
	pass
func heat_to_color(heat: float) -> Color:
	var t = clamp(heat / 25.0, 0.0, 1.0)
	return trail_color.lerp(heat_color, t)	
	
func update_gradient_color():
	var grad := Gradient.new()
	var count := point_queue.size()
	if count < 2:
		return
	for i in range(count):
		var t := float(i) / float(count - 2)  # 0 → head, 2 → tail
		var heat_color := heat_to_color(max(damp_queue[i],0.0))
		heat_color.a = 1.0 - t
		grad.add_point(t, heat_color)
	gradient = grad
	return
