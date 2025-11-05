extends Sprite2D

@onready var attraction_effect = $attraction_effect
@onready  var docking_distant_node = $docking_radius
@onready var timer = $timer
@export var max_total_claim:int = 1
@export var max_time_to_dock:float  = 3.0
var time_docking:float = 0
var ship_docked:bool = false
var total_claim:int= 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ShipManager.a_planet_claimed.connect(planet_claimed)
	attraction_effect.visible = false
	timer.visible = false
	attraction_effect.frame = 0
	pass # Replace with function body.
func planet_claimed():
	total_claim += 1
	return
func check_ship_distance(delta:float):
	if ship_docked:
		return
	var ship_center:Vector2 = (ShipManager.active_ship.v_balls[0]._owner.global_position\
							 +ShipManager.active_ship.v_balls[1]._owner.global_position\
							 +ShipManager.active_ship.v_balls[2]._owner.global_position)/3.0
	var distance = (ship_center - self.global_position).length()
	var max_distance = (global_position - docking_distant_node.global_position).length()
	if distance <= max_distance:
		time_docking += delta
		timer.text = str("%.2f"% (max_time_to_dock-time_docking))
		attraction_effect.self_modulate = Color(1,0,1,1)
		if time_docking>=max_time_to_dock:
			timer.text = "Docked"
			ship_docked = true
			ShipManager.ship_docked.emit()
	else:
		attraction_effect.self_modulate = Color(1,1,1,1)
		time_docking = 0
		timer.text = str("%.2f"%max_time_to_dock)
	return

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if attraction_effect.visible:
		check_ship_distance(delta)
		return
	if ShipManager.active_ship.resource >= 100 && (total_claim>=max_total_claim):
		attraction_effect.visible = true
		timer.visible = true
	pass
