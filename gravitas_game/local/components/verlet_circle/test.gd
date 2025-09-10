extends Node2D

var printed:bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !printed && PointsManager.all_points.size()>=2:
		PointsManager.print_all()
		printed = true
	pass
