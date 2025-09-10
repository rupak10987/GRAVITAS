extends Control

var time_passed:float = 0
var rng = RandomNumberGenerator.new()
func _ready() -> void:
	rng.randomize()
	return

func _process(delta: float) -> void:
	time_passed += delta
	if time_passed>1.5:
		time_passed = 0
		for circ in PointsManager.all_points:
			var x = rng.randi_range(-100, 100)
			var y = rng.randi_range(-100, 100)
			circ.add_force(Vector2(float(x),float(y)))
	pass
