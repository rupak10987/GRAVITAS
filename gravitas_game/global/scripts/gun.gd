extends Node2D
@export var shoot_cool_down_time:float = 0.3
var released_time:float = 0
var shoot:bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	return

func process_input(delta:float):
	if !shoot:
		if Input.is_action_pressed("shoot"):
			shoot = true
			
			var bullet = Node2D.new()
			bullet.global_position = ShipManager.gun_position
			add_child(bullet)
			var bullet_texture = Sprite2D.new()
			bullet_texture.texture = load("res://assets/radar/radar_resources.png")
			bullet.add_child(bullet_texture)
			var verlet_point = Verlet_point.new()
			verlet_point.setup((bullet.global_position - ShipManager.gun_direction*20),2,0.1,bullet,false)
			verlet_point.is_bullet = true
	return
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	process_input(delta)
	
	if shoot:
		released_time += delta
		if released_time >= shoot_cool_down_time:
			released_time = 0
			shoot = false
	pass
