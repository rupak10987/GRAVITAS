extends Node2D

@export var home_planet:Node2D = null
@export var enemy_count:int = 5
@export var enemy_diameter:float = 25
var points:Array[Enemy_point] = []
var tex: Texture2D
var rng = RandomNumberGenerator.new()

func _ready() -> void:
	tex = load("res://assets/stationary_gun/gun_rotor.png")
	randomize()
	for i in range(enemy_count):
		var enemy_node=Node2D.new()
		enemy_node.global_position = home_planet.global_position + \
		Vector2(rng.randf_range(-5.0, 5.0),rng.randf_range(-5.0, 5.0)).normalized() * home_planet.get_verlet_point().radius 
		add_child(enemy_node)
		var enemy_texture = Sprite2D.new()
		enemy_texture.texture = tex
		enemy_texture.scale = Vector2((enemy_diameter)/50.0,(enemy_diameter)/50.0)
		enemy_node.add_child(enemy_texture)
		
		points.append(Enemy_point.new())
		points[i].setup(enemy_node.global_position,enemy_diameter/2.0,0.1,enemy_node,false,1000)
		points[i].is_enemy = true
		points[i].owner_planet=home_planet.get_verlet_point()
	return


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for child in get_children():
		var dir:Vector2 = (ShipManager.gun_position - child.global_position).normalized()
		
		child.global_rotation = dir.angle()
	return
