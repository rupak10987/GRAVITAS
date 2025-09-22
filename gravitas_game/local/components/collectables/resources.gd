extends Node2D
@export var source_planet:Node2D = null
@export var resource_count:int = 10
@export var resource_rad:float = 10
var points:Array[Resource_point] = []
var points_owner:Array[Node2D] = []
var points_sprite:Array[Sprite2D] = []
var rng = RandomNumberGenerator.new()
var tex: Texture2D
func _ready() -> void:
	tex = load("res://assets/orb.png")
	randomize()
	for i in range(resource_count):
		points_owner.append(Node2D.new())
		points_owner[i].global_position = source_planet.global_position + \
		Vector2(rng.randf_range(-5.0, 5.0),rng.randf_range(-5.0, 5.0))
		points_sprite.append(Sprite2D.new())
		points_sprite[i].texture = tex
		points_sprite[i].scale = Vector2((resource_rad*2)/100.0,(resource_rad*2)/100.0)
		points_owner[i].add_child(points_sprite[i])
		get_parent().add_child.call_deferred(points_owner[i])
		
		points.append(Resource_point.new())
		points[i].setup(points_owner[i].global_position,resource_rad,0.1,points_owner[i],false,10000,0.15,true,false,"caged")
		points[i].set_owener_planet(source_planet.get_verlet_point())
	return


#func _process(delta: float) -> void:
	#for i in points:
		#i.update(delta)
	#pass
