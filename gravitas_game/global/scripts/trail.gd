extends Line2D

var point_queue:Array = []
@export var max_length = 2000
@export var trail_color:Color = Color.WHITE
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
	for p in point_queue:
		add_point(p)
	pass
