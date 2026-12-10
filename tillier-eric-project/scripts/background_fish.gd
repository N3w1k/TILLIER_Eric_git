class_name BackgroundFish
extends Fish

var speed: float = randf_range(50.0, 600.0) 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_texture_fish()
	_scale_fish()
	_orient_fish()
	_debug_fish()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_move_fish(speed,_delta)
	pass


func _flee_player() -> void:
	pass
