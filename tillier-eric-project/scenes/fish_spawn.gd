extends Node2D

var fish := Fish.new()

## Used to give the fish a random speed. 
var fish_speed: float = randf_range(50.0, 400.0) 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fish._ready()
	fish._debug_fish() 
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	fish._move_fish(fish_speed, delta)
	pass
