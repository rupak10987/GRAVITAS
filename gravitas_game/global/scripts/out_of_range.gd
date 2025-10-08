extends Label

func _ready() -> void:
	visible = false
	ShipManager.out_of_range.connect(out_range)
	pass # Replace with function body.

func out_range(t:bool):
	visible = t
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
