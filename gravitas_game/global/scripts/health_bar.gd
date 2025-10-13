extends TextureProgressBar


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_node("dead").visible = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	value = ShipManager.ship_health
	if ShipManager.ship_health<=0:
		get_node("dead").visible = true
	
	pass
