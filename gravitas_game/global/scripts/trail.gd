extends Line2D

var point_queue:Array = []

@export var max_length = 2000
@export var trail_color:Color = Color.WHITE

@export var zagged_trail:bool = false
@export_range(0, 10, 0.1) var zagged_amount: float = 5.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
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
	var pos = get_parent().global_position
	point_queue.push_front(pos)
	if point_queue.size() > max_length:
		point_queue.pop_back()
	clear_points()	
	var stride_length = 30
	var offset = 0
	for i in range(point_queue.size()):
		if !zagged_trail:
			add_point(point_queue[i])
			continue
		if i==0: 
			continue
		var multiplier = sin(offset*2.0*PI/stride_length)	
		var dir:Vector2 = (point_queue[i] - point_queue[i-1])
		var dir_right = Vector2(dir.y, dir.x).normalized()
		if dir_right == Vector2(0,0):
			continue
		var new_point = point_queue[i] + dir_right*multiplier*100*i/max_length
		add_point(new_point)
		offset = (offset + 1) % stride_length
	pass
