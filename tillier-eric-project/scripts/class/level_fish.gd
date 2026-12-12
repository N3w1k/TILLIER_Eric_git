class_name LevelFish
extends Fish

var speed: float = randf_range(50.0, 600.0) 
var fled: bool = false
@export var sound_list: Array[AudioStreamPlayer2D]


func _ready() -> void:
	_texture_fish()
	_scale_fish()
	_orient_fish()
	_debug_fish()

func _process(_delta: float) -> void:
	_move_fish(speed,_delta)
