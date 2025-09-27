extends Control
@export var max_resource_to_show:int = 23
@onready var mask = $mask
@onready var grid = $mask/grid
@onready var resources = $mask/resources
var resource_list:Array[Sprite2D] = []
var orb:Texture2D = preload("res://assets/radar/radar_resources.png") 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(max_resource_to_show):
		resource_list.append(Sprite2D.new())
		resource_list[i].texture = orb
		resources.add_child(resource_list[i])
	return


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	mask.rotation_degrees -= 150*delta
	grid.rotation_degrees += 150*delta
	resources.rotation_degrees += 150*delta
	
	var r_size = PointsManager.resource_dir.size()
	var	v_size = min(r_size, max_resource_to_show)
		
	for i in range(v_size):
		if resources.get_child(i) == null:
			continue
		resources.get_child(i).visible = true
		var _offset:Vector2 = PointsManager.resource_dir[i].normalized() * clamp((150.0/1000.0) * PointsManager.resource_dir[i].length(),0,150)
		resources.get_child(i).global_position = grid.global_position + _offset
		
	if v_size<r_size:
		return
	
	for i in range(r_size,max_resource_to_show):	
		if resources.get_child(i) == null:
			continue
		resources.get_child(i).visible = false
	pass
