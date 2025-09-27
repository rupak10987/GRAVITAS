extends TextureRect
@onready var fuel_indicator = $indicator


func _ready() -> void:
	fuel_indicator.rotation_degrees = 0
	return


func _process(delta: float) -> void:
	fuel_indicator.rotation_degrees = (90.0*ShipManager.fuel)/100.0
	pass
