extends Line2D
const e:float = 2.718
var point_queue:Array = []
var phase_queue:Array = []
var phase = 0
var max_length = 40
var trail_color:Color = Color.WHITE
var zagged_trail:bool = false
var zagg_wavelength:int = 3
var zagg_amplitude:int = 10
var follow_node:Node2D = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	width = 0.8
	var g = Gradient.new()
	g.set_color(0, trail_color)
	g.set_color(1, Color(1, 1, 1, 0))  # fade out to transparent
	gradient = g
	pass # Replace with function body.

func set_trail_color(color:Color):
	default_color = color
func set_trail_gradient_color(color:Color):
	gradient.set_color(0,color)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if follow_node == null:
		point_queue.clear()
		phase_queue.clear()
		clear_points()
		self.queue_free()
		return
	
	var pos = follow_node.global_position
	phase = (phase+1)%zagg_wavelength
	phase_queue.push_front(phase)
	point_queue.push_front(pos)
	if point_queue.size() > max_length:
		point_queue.pop_back()
		phase_queue.pop_back()
	clear_points()	
	
	for i in range(point_queue.size()):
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
		
		var new_point = point_queue[i] + dir_right*multiplier*zagg_amplitude*(i)/max_length
		add_point(new_point)
	pass
