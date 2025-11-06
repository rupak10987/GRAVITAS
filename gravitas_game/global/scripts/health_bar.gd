extends TextureProgressBar

@export var dead_text:Label = null
@onready var text_percent = $"../Label"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dead_text.visible = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	value = ShipManager.ship_health
	text_percent.text = str(clamp(int(ShipManager.ship_health),0,100))+"%"
	if ShipManager.ship_health<=0:
		dead_text.visible = true
	
	pass
