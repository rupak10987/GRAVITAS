extends Sprite2D

@onready var commet = $comets
@export var comet_time:float = 5.0
var time_elapsed = 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func comet_finished():
	commet.visible = false

func play_comet():
	commet.visible = true
	commet.frame = 0
	commet.play("default")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_elapsed+=delta
	if time_elapsed>comet_time:
		time_elapsed = 0
		play_comet()
		
	pass
