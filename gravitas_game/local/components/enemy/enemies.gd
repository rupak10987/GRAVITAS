extends Node2D

@export var home_planet:Node2D = null
@export var enemy_count:int = 5
@export var enemy_diameter:float = 25
var points:Array[Enemy_point] = []
var tex: Texture2D
var tex_base: Texture2D
var rng = RandomNumberGenerator.new()

func _ready() -> void:
	tex = load("res://assets/tank/tank_rotator_part.png")
	tex_base = load("res://assets/tank/tank_static_part.png")
	if enemy_count>0:
		home_planet.set_can_be_claim_status(false)
	randomize()
	for i in range(enemy_count):
		var enemy_node=Node2D.new()
		enemy_node.global_position = home_planet.global_position + \
		Vector2(rng.randf_range(-5.0, 5.0),rng.randf_range(-5.0, 5.0)).normalized() * home_planet.get_verlet_point().radius 
		add_child(enemy_node)
		
		var enemy_texture_base = Sprite2D.new()
		enemy_texture_base.texture = tex_base
		enemy_texture_base.scale = Vector2((enemy_diameter)/50.0,(enemy_diameter)/50.0)
		enemy_node.add_child(enemy_texture_base)
		
		var enemy_texture = Sprite2D.new()
		enemy_texture.texture = tex
		enemy_texture.scale = Vector2((enemy_diameter)/50.0,(enemy_diameter)/50.0)
		enemy_node.add_child(enemy_texture)
		
		points.append(Enemy_point.new())
		points[i].setup(enemy_node.global_position,enemy_diameter/2.0,0.1,enemy_node,false,1000)
		points[i].last_shoot_time = randf_range(0,1)
		points[i].is_enemy = true
		points[i].owner_planet=home_planet.get_verlet_point()
	return


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var active_points:int = 0
	for point in points:
		if point==null:
			continue 
		active_points += 1
		#base direction
		var base_dir:Vector2 = point._owner.global_position - home_planet.global_position
		point._owner.get_child(0).global_rotation = base_dir.angle() + PI/2
		#nol direction	
		var dir:Vector2 = (ShipManager.gun_position - point._owner.global_position).normalized()
		point._owner.get_child(1).global_rotation = dir.angle()
		
		if !point.shoot:
			point.shoot = true
			
			var bullet = Node2D.new()
			var bullet_position = point._owner.global_position + dir*enemy_diameter
			bullet.global_position = bullet_position
			add_child(bullet)
			var bullet_texture = Sprite2D.new()
			bullet_texture.texture = load("res://assets/bullet_texture.png")
			bullet_texture.self_modulate = Color.LIGHT_CORAL
			bullet.add_child(bullet_texture)
			
			#var trail_bullet = Line2D.new()
			#var trail_script = load("res://global/scripts/trail_bullet.gd")
			#trail_bullet.set_script(trail_script)
			#trail_bullet.follow_node = bullet
			#trail_bullet.zagged_trail = true
			#add_child(trail_bullet)
			
			var verlet_point = Verlet_point.new()
			verlet_point.setup((bullet_position - dir*20),5,0.01,bullet,false)
			verlet_point.is_bullet = true
			verlet_point.is_enemy_bullet = true
	if !home_planet.get_claim_status():
		if active_points==0:
			home_planet.set_can_be_claim_status(true)
	return
