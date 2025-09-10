extends Node2D

var v_point:Verlet_point
@export var mass:float = 1
@export var rad:float = 50
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	v_point = Verlet_point.new()
	v_point.setup(self.global_position,rad,mass)
	
	return # Replace with function body.

func _draw() -> void:
	draw_circle(v_point.cur_pos,v_point.radius,Color(255,255,255))
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	v_point.update(delta)
	queue_redraw()
	pass
