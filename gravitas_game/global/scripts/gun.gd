extends Control
@export var shoot_cool_down_time:float = 0.3

var released_time:float = 0
var shoot:bool = false
@onready var muzzle_node = $muzzle
@export var muzzle_distance_from_gun_head:int = 10
var muzzle_textures = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(0,13):
		muzzle_textures.append(load("res://assets/effects/muzzle/%d.png" % i))
	return
	
func muzzle(_position:Vector2, _direction:Vector2):
	var anim_sprite = AnimatedSprite2D.new()
	muzzle_node.add_child(anim_sprite)
	anim_sprite.global_position = _position + _direction*muzzle_distance_from_gun_head
	anim_sprite.rotation = _direction.angle()
	anim_sprite.scale = Vector2(0.7,0.7)
	var frames = SpriteFrames.new()
	for tex in muzzle_textures:
		frames.add_frame("default", tex)
	frames.set_animation_loop("default", false)
	frames.set_animation_speed("default",24)
	anim_sprite.sprite_frames = frames
	anim_sprite.animation_finished.connect(func(): on_muzzle_playing_finished(anim_sprite))
	anim_sprite.frame = 0
	anim_sprite.play("default")
	return
func on_muzzle_playing_finished(sprite: AnimatedSprite2D):
	sprite.queue_free()
	return	
func process_input(delta:float):
	if !shoot:
		if Input.is_action_pressed("shoot"):
			muzzle(ShipManager.gun_position,ShipManager.gun_direction)
			shoot = true
			var bullet = Node2D.new()
			bullet.global_position = ShipManager.gun_position + ShipManager.gun_del_s
			add_child(bullet)
			var bullet_texture = Sprite2D.new()
			bullet_texture.texture = load("res://assets/bullet_texture.png")
			bullet.add_child(bullet_texture)
			
			var verlet_point = Verlet_point.new()
			verlet_point.setup((ShipManager.gun_position - ShipManager.gun_direction*20),5,0.01,bullet,false)
			verlet_point.is_bullet = true
			
			#var trail_bullet = Line2D.new()
			#var trail_script = load("res://global/scripts/trail_bullet.gd")
			#trail_bullet.set_script(trail_script)
			#trail_bullet.follow_node = bullet
			#trail_bullet.zagged_trail = true
			#add_child(trail_bullet)
			
			for balls in ShipManager.active_ship.v_balls:
				balls.add_force(ShipManager.gun_direction*-5)
			
	return
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#for child in muzzle_node.get_children():
		#child.global_position = ShipManager.gun_position + ShipManager.gun_direction*muzzle_distance_from_gun_head
		#child.rotation = ShipManager.gun_direction.angle()
	process_input(delta)
	
	if shoot:
		released_time += delta
		if released_time >= shoot_cool_down_time:
			released_time = 0
			shoot = false
	pass
