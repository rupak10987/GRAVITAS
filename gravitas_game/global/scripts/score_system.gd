extends Control
@export  var enemy_dead_texture:Texture2D = null
@onready var show_queue = $queue
var popups:Dictionary = {}
var gaps_between_two:float = 20.0
var next_id = 0
var size_of_texture = 50
func _ready() -> void:
	ShipManager.enemy_killed.connect(add_enemy_dead_score)
	pass # Replace with function body.

func add_enemy_dead_score():
	var sprite = Sprite2D.new()
	sprite.texture = enemy_dead_texture
	show_queue.add_child(sprite)
	popups[next_id] = {
		"timer" = 3,
		"sprite" = sprite
	}
	next_id += 1 
	return
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if popups.is_empty():
		return
	var to_remove = []
	for id in popups.keys():
		var data = popups[id]
		data["timer"] -= delta  # Update timer
		data["sprite"].scale = Vector2(1,1)*clamp(pow(data["timer"],10),0,1 )#reduce scale with time
		if data["timer"] <= 0.0:  # after 3 seconds
			to_remove.append(id)
	for id in to_remove:
		popups[id]["sprite"].queue_free()  # remove from scene
		popups.erase(id)
	#show_in the queue
	var offset = -(len(popups) - 1) * size_of_texture
	var i = 0
	for id in popups.keys():
		popups[id]["sprite"].position = lerp(popups[id]["sprite"].position,Vector2(offset + (i * size_of_texture), 0),0.1)
		i +=  1
	pass
