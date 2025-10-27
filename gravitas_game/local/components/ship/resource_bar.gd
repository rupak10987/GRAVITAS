extends Sprite2D

@onready var gathered = $TextureProgressBar
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	return # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	gathered.value = ShipManager.active_ship.resource
	return
