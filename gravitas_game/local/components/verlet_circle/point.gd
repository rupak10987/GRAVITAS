extends Node2D

var v_point:Verlet_point
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	v_point = Verlet_point.new()
	v_point.setup(self.global_position)
	v_point.add_force(Vector2(50,50))
	return # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
