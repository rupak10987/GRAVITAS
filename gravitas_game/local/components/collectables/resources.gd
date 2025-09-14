extends Node2D
@export var source_planet:Node2D = null
@export var resource_count:int = 10

var points:Array[Resource_point] = []
var points_owner:Array[Node2D] = []
var rng = RandomNumberGenerator.new()
func _ready() -> void:
	randomize()
	for i in range(resource_count):
		points_owner.append(Node2D.new())
		points_owner[i].global_position = source_planet.global_position + \
		Vector2(rng.randf_range(-5.0, 5.0),rng.randf_range(-5.0, 5.0))
		get_parent().add_child.call_deferred(points_owner[i])
		
		points.append(Resource_point.new())
		points[i].setup(points_owner[i].global_position,10,0.1,points_owner[i],false,10000,0.15,true,false,"caged",source_planet.get_verlet_point())
	return

func _draw():
	for l in points:
		if l._owner != null:
			draw_circle(l._owner.global_position,l.radius,Color.GREEN,false,3)
	return

func _process(delta: float) -> void:
	for i in points:
		i.update(delta)
	queue_redraw()
	pass
