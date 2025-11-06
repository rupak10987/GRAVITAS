extends Sprite2D

@export var max_plnet_claimed = 3
var cur_claimed_amount = 0
@onready var count = $Label
@onready var count_progress = $TextureProgressBar
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	count.text = str(cur_claimed_amount) + "/" +str(max_plnet_claimed)
	ShipManager.a_planet_claimed.connect(planet_claimed)
	count_progress.value = 0
	pass # Replace with function body.

func planet_claimed():
	cur_claimed_amount += 1
	count.text = str(cur_claimed_amount) + "/" +str(max_plnet_claimed)
	count_progress.value = (cur_claimed_amount*100.0)/max_plnet_claimed
	return
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
