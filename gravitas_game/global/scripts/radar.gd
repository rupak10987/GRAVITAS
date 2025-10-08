extends Control
@export var max_resource_to_show:int = 23
@export var satelite:Sprite2D = null
@export var ship_forward:Node2D = null
@export var radar_refresh_rate:int = 150
@onready var mask = $mask
@onready var grid = $mask/grid
@onready var resources = $mask/resources
@onready var satelites = $mask/satelite
@onready var centre_ship = $centre
var resource_list:Array[Sprite2D] = []
var orb:Texture2D = preload("res://assets/radar/radar_resources.png")

var sat_tex = preload("res://assets/radar/radar_satelite.png")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	satelites.add_child(Sprite2D.new())
	satelites.get_child(0).texture = sat_tex
	
	for i in range(max_resource_to_show):
		resource_list.append(Sprite2D.new())
		resource_list[i].texture = orb
		resources.add_child(resource_list[i])
	return


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	mask.rotation_degrees -= radar_refresh_rate*delta
	grid.rotation_degrees += radar_refresh_rate*delta
	resources.rotation_degrees += radar_refresh_rate*delta
	centre_ship.rotation = ShipManager.ship_rotation
	#satelites.rotation_degrees += 150*delta
	
	#satelite icon
	var sat_dir = satelite.global_position - ship_forward.global_position
	var sat_offset:Vector2 = sat_dir.normalized() * clamp((150.0/1000.0) * sat_dir.length(),0,150)
	satelites.global_position = grid.global_position + sat_offset
	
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
	return
