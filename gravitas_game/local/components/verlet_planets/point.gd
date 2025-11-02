extends Node2D

var v_point:Verlet_point

@export var mass:float
@onready var initial_dir = $initial_dir_vector
@export var initial_vel:float = 1.0
@export var stationary:bool = false
var flag:Sprite2D
var flag_stick:Sprite2D

var flag_set:bool = false
var scale_adjust

func _ready() -> void:
	flag = Sprite2D.new()
	flag.texture = load("res://assets/flag/flag.png")
	flag.visible = false
	add_child(flag)
	
	flag_stick = Sprite2D.new()
	flag_stick.texture = load("res://assets/flag/flag_stick.png")
	#flag_stick.visible = false
	add_child(flag_stick)
	
	v_point = Verlet_point.new()
	var rad = self.scale*250
	var prev_pos =self.global_position- (initial_dir.global_position- self.global_position).normalized()*initial_vel
	v_point.setup(prev_pos,rad.x,mass,self,stationary)
	v_point.is_planet = true
	return

func get_verlet_point():
	return v_point
	
func set_can_be_claim_status(b:bool):
	v_point.can_be_claimed = b

func get_claim_status()->bool:
	return v_point.claimed

func calculate_flag_height():
	if flag_set:
		return
	var stick_height = flag_stick.texture.get_height()
	var flag_height = flag.texture.get_height()
	var dir:Vector2 = (ShipManager.active_ship.v_balls[1]._owner.global_position - v_point._owner.global_position).normalized()
	flag_stick.position +=  scale*250 * dir
	flag_stick.rotation = dir.angle() + PI/2
	flag_set = true
	return

func _process(delta: float) -> void:
	
	if get_claim_status():
		flag.visible = true
		calculate_flag_height()
		flag_set = true
		
	else:
		flag.visible = false
	#process claiming flag
	return
