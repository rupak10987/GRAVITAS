extends Control
@export var max_resource_to_show:int = 23
@export var max_enemy_to_show:int = 10
@export var max_planets_to_show:int = 2

@export var satelite:Sprite2D = null
@export var ship_forward:Node2D = null
@export var radar_refresh_rate:int = 150
@onready var mask = $mask
@onready var grid = $mask/grid
@onready var resources = $mask/resources
@onready var satelites = $mask/satelite
@onready var enemies = $mask/enemies
@onready var planets = $mask/planets
@onready var centre_ship = $centre

var orb:Texture2D = preload("res://assets/radar/radar_resources.png")
var sat_tex:Texture2D = preload("res://assets/radar/radar_satelite.png")
var enemy_tex:Texture2D = preload("res://assets/radar/radar_enemy.png")
var planet_tex:Texture2D = preload("res://assets/level_bkg.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	grid.self_modulate = Color(1,1,1,0.3)
	satelites.add_child(Sprite2D.new())
	satelites.get_child(0).texture = sat_tex
	initialize_dynamic_elements(1,satelites,sat_tex)
	initialize_dynamic_elements(max_resource_to_show,resources,orb)
	initialize_dynamic_elements(max_enemy_to_show,enemies,enemy_tex)
	initialize_dynamic_elements(max_planets_to_show,planets,planet_tex)
	return

func initialize_dynamic_elements(max_to_show:int, _parent_:Node2D, tex:Texture2D):
	for i in range(max_to_show):
		var sprite = Sprite2D.new()
		sprite.texture = tex
		_parent_.add_child(sprite)
	return

func show_dynamic_elements(stored_entities:Array, max_to_show:int, _parent_:Node2D, scaling:bool = false, scale_array:Array = []):
	var r_size = stored_entities.size()
	var	v_size = min(r_size, max_to_show)
	for i in range(v_size):
		if _parent_.get_child(i) == null:
			continue
		_parent_.get_child(i).visible = true
		var _offset:Vector2 = stored_entities[i].normalized() * clamp((150.0/1000.0) * stored_entities[i].length(),0,150)
		_parent_.get_child(i).global_position = grid.global_position + _offset
		if scaling:
			_parent_.get_child(i).scale = Vector2(0.03,0.03)*clamp((150.0/1000.0) * scale_array[i],0,150)
	if v_size<r_size:
		return
	for i in range(r_size,max_to_show):	
		if _parent_.get_child(i) == null:
			continue
		_parent_.get_child(i).visible = false
	return
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	mask.rotation_degrees -= radar_refresh_rate*delta
	grid.rotation_degrees += radar_refresh_rate*delta
	satelites.rotation_degrees += radar_refresh_rate*delta
	resources.rotation_degrees += radar_refresh_rate*delta
	enemies.rotation_degrees += radar_refresh_rate*delta
	planets.rotation_degrees += radar_refresh_rate*delta
	centre_ship.rotation = ShipManager.ship_rotation
	
	var sat_dir:Array = [satelite.global_position - ship_forward.global_position]
	show_dynamic_elements(sat_dir,1,satelites)
	show_dynamic_elements(PointsManager.resource_dir,max_resource_to_show,resources)
	show_dynamic_elements(PointsManager.enemy_dir,max_enemy_to_show,enemies)
	show_dynamic_elements(PointsManager.planet_dir,max_planets_to_show,planets,true,PointsManager.planet_rad)
	return
