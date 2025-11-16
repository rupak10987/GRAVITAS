extends Node2D
var rng:RandomNumberGenerator
var collision_textures = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(1,20):
		collision_textures.append(load("res://assets/effects/collision_effect/%d.png" % i))
	rng = RandomNumberGenerator.new()
	PointsManager.collision_happened.connect(draw_collision)
	pass # Replace with function body.

func draw_collision(g_position:Vector2, scale_normalized:float):
	var anim_sprite = AnimatedSprite2D.new()
	add_child(anim_sprite)
	anim_sprite.global_position = g_position
	anim_sprite.rotation_degrees = rng.randi_range(0, 360)
	anim_sprite.scale = Vector2(scale_normalized, scale_normalized)
	var frames = SpriteFrames.new()
	for tex in collision_textures:
		frames.add_frame("default", tex)
	frames.set_animation_loop("default", false)
	frames.set_animation_speed("default",60)
	anim_sprite.sprite_frames = frames
	anim_sprite.animation_finished.connect(func(): _on_animation_finished(anim_sprite))
	anim_sprite.frame = 0
	anim_sprite.play("default")
	return

func _on_animation_finished(sprite: AnimatedSprite2D):
	sprite.queue_free()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
