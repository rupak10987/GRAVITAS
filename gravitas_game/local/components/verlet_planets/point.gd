extends Node2D

var v_point:Verlet_point
@export var mass:float
@onready var initial_dir = $initial_dir_vector
@export var initial_vel:float = 1.0
@export var stationary:bool = false

var scale_adjust

func _ready() -> void:
	v_point = Verlet_point.new()
	var rad = self.scale*250
	var prev_pos =self.global_position- (initial_dir.global_position- self.global_position).normalized()*initial_vel
	v_point.setup(prev_pos,rad.x,mass,self,stationary)
	return

func get_verlet_point():
	return v_point
#
#func _process(delta: float) -> void:
	#v_point.update(delta) #updates the planets positions
	#pass
