extends ColorRect

var rad = 0.0
var fade = 1.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#material.set_shader_parameter("radius", 0.4)
	return
func _process(delta: float) -> void:
	if fade<0.0:
		get_parent().queue_free()
		return
		
	rad += delta
	fade -= delta*10
	#size = Vector2(rad*3,rad*3)
	material.set_shader_parameter("radius", rad)
	material.set_shader_parameter("fade", fade)
	
	pass
