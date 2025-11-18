extends Node2D

var v_point:Verlet_point

@export var mass:float
@onready var initial_dir = $initial_dir_vector
@export var initial_vel:float = 1.0
@export var stationary:bool = false
var flag:Sprite2D
var flag_stick:Sprite2D

var flag_set:bool = false
var scale_adjust
var explosion_textures=[]
var shockwave_scene = preload("res://local/components/shockwave/shockwave.tscn")
func _ready() -> void:
	for i in range(1,10):
		explosion_textures.append(load("res://assets/effects/explosion/000%d.png" % i))
	for i in range(10,36):
		explosion_textures.append(load("res://assets/effects/explosion/00%d.png" % i))
		
	flag = Sprite2D.new()
	flag.texture = load("res://assets/flag/Bangladesh_flag.png")
	flag.visible = false
	add_child(flag)
	
	flag_stick = Sprite2D.new()
	flag_stick.texture = load("res://assets/flag/flag_stick.png")
	flag_stick.visible = false
	add_child(flag_stick)
	
	v_point = Verlet_point.new()
	var rad = self.scale*250
	var prev_pos =self.global_position- (initial_dir.global_position- self.global_position).normalized()*initial_vel
	v_point.setup(prev_pos,rad.x,mass,self,stationary)
	v_point.is_planet = true
	return

func get_verlet_point():
	return v_point
	
func set_can_be_claim_status(b:bool):
	v_point.can_be_claimed = b

func get_claim_status()->bool:
	return v_point.claimed

func calculate_flag_height():
	if flag_set:
		return
	var stick_height = flag_stick.texture.get_height()
	var flag_height = flag.texture.get_height()
	var planet_rad = scale.x * 250
	var dir:Vector2 = (ShipManager.active_ship.v_balls[1]._owner.global_position - v_point._owner.global_position).normalized()
	flag_stick.global_position =  v_point._owner.global_position + (planet_rad * dir) + dir*scale.x*stick_height/2.0
	var progress_prportionate_to_height:float = (stick_height*scale.x - scale.x*flag_height)*v_point.claim_progress/100.0
	flag.global_position = (flag_stick.global_position  + dir*progress_prportionate_to_height) - dir*scale.x*stick_height/2.0  + dir*scale.x*flag_height/2.0
	flag_stick.global_rotation = dir.angle() + PI/2
	flag.global_rotation = dir.angle() + PI/2
	
	return
func explode_ground_enemy(enemy_pos:Vector2):
	ShipManager.shake_cam.emit()
	var anim_sprite = AnimatedSprite2D.new()
	add_child(anim_sprite)
	var dir = (enemy_pos - v_point._owner.global_position).normalized()
	var planet_rad = scale.x * 250
	anim_sprite.global_rotation = dir.angle() + PI/2
	anim_sprite.global_position =  v_point._owner.global_position + (planet_rad * dir)
	anim_sprite.scale = Vector2(1.7/scale.x,1.7/scale.y)
	var frames = SpriteFrames.new()
	for tex in explosion_textures: 
		frames.add_frame("default", tex)
	frames.set_animation_loop("default", false)
	frames.set_animation_speed("default",60)
	anim_sprite.sprite_frames = frames
	anim_sprite.animation_finished.connect(func(): _on_animation_finished(anim_sprite))
	anim_sprite.frame = 0
	anim_sprite.play("default")
	var shockwave = shockwave_scene.instantiate()
	add_child(shockwave)
	shockwave.global_position = anim_sprite.global_position
	shockwave.scale = Vector2(1.7/scale.x,1.7/scale.y)
	return
	
func _on_animation_finished(sprite: AnimatedSprite2D):
	sprite.queue_free()
func _process(delta: float) -> void:
	if !v_point.can_be_claimed:
		return
	if flag_set:
		return
	if v_point.claim_progress>0:
		flag_stick.visible= true
		flag.visible = true
		calculate_flag_height()
		if v_point.claimed:
			flag_set = true
	else:
		flag_stick.visible= false
		flag.visible = false
	return
