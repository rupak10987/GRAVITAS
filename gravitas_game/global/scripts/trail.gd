extends Line2D

var point_queue:Array = []
@export var max_length = 20
@export var trail_color:Color
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gradient.set_color(0, trail_color)
	pass # Replace with function body.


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
