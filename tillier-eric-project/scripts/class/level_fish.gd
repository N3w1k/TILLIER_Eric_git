class_name LevelFish
extends Fish
## Class used in the level scene to spawn fish. 

var speed: float = randf_range(50.0, 600.0) 


func _ready() -> void:
	_texture_fish()
	_scale_fish()
	_orient_fish()
	_debug_fish()

func _process(_delta: float) -> void:
	_move_fish(speed,_delta)

