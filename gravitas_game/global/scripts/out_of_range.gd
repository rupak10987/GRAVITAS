extends Label
var time_elapsed_out_of_range:float = 5.0
var out_prev_state:bool = false
func _ready() -> void:
	time_elapsed_out_of_range = 5.0
	visible = false
	ShipManager.out_of_range.connect(out_range)
	pass # Replace with function body.

func out_range(t:bool):
	if out_prev_state == t:
		return
	visible = t
	
	out_prev_state = t
	if t:
		time_elapsed_out_of_range -= 0.1
	else:
		time_elapsed_out_of_range = 5.0
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if time_elapsed_out_of_range<5.0:
		time_elapsed_out_of_range -= delta
		if time_elapsed_out_of_range <0:
			ShipManager.ship_health = 0
			time_elapsed_out_of_range = 5.0
	if out_prev_state:
		if ShipManager.ship_health>0:
			text = str("Ship Out Of Range\n Return in \n","%.2f" %time_elapsed_out_of_range, "\nSeconds")
		else:
			text = ""
	pass
