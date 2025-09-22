extends ColorRect

@export var cam_node: Camera2D  
@export var max_sources: int = 12
@onready var mat: ShaderMaterial = self.material
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not mat:
		push_error("GridOverlay: attach a ShaderMaterial to this ColorRect first.")
	return


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not mat:
		return
	var vp_rect = get_viewport().get_visible_rect()
	var vp_size = vp_rect.size
	
	var srcs = PackedVector2Array()
	var masses = PackedFloat32Array()
	var count = 0
	
	for p in PointsManager.all_points:
		if count>= max_sources:
			break
		if p.is_resource:
			continue
		var world_pos: Vector2 = p._owner.global_position
		var cam_pos: Vector2 = cam_node.global_position
		var cam_zoom: Vector2 = cam_node.zoom
		var screen_pos: Vector2 = (world_pos - cam_pos) / cam_zoom + vp_size * 0.5
		
		# normalized (0..1)
		var norm = Vector2(screen_pos.x / vp_size.x, screen_pos.y / vp_size.y)
		srcs.append(norm)
		masses.append(p.mass)
		count += 1
		#print(p.mass)	
	mat.set_shader_parameter("source_count", count)
	mat.set_shader_parameter("masses", masses)
	mat.set_shader_parameter("sources", srcs)
	pass
