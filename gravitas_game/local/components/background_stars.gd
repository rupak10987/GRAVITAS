extends Node2D

@export var total_stars:int = 40
@export var total_cometss:int = 10
@export var total_shiny_big_stars = 25
@export var center:Node2D = null
@export  var distribution_rad:Node2D = null
var rng = RandomNumberGenerator.new()
var comet_scene = preload("res://local/components/comet/comets.tscn")
var star_textures = {
	0:preload("res://assets/far_stars/1.png"),
	1:preload("res://assets/far_stars/2.png"),
	2:preload("res://assets/far_stars/3.png"),
	3:preload("res://assets/far_stars/4.png"),
}
var shiny_star_texture = preload("res://assets/shiny_stars.png")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	var distance = (center.global_position - distribution_rad.global_position).length()
	for i in range(total_stars):
		var star = Sprite2D.new()
		star.texture = star_textures[randi_range(0,3)]
		star.global_position = center.global_position + randi_range(0,2*distance)*Vector2(randf_range(-1,1),randf_range(-1,1))
		star.rotation_degrees = randf_range(0,360)
		var rand_scale:float = randf_range(1,3)
		star.scale = Vector2(rand_scale,rand_scale)
		star.self_modulate = Color(1,1,1,randf_range(0.3,1))
		add_child(star)
	for i in range(total_cometss):
		var comet = comet_scene.instantiate()
		comet.global_position = center.global_position + randi_range(0,2*distance)*Vector2(randf_range(-1,1),randf_range(-1,1))
		comet.rotation_degrees = randf_range(0,360)
		add_child(comet)
	for i in range(total_shiny_big_stars):
		var s_star = Sprite2D.new()
		s_star.texture = shiny_star_texture
		s_star.global_position = center.global_position + randi_range(0,2*distance)*Vector2(randf_range(-1,1),randf_range(-1,1))
		s_star.rotation_degrees = randf_range(0,360)
		var rand_scale:float = randf_range(0.2,0.7)
		s_star.scale = Vector2(rand_scale,rand_scale)
		s_star.self_modulate = Color(1,1,1,randf_range(0.3,1))
		add_child(s_star)
		
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
