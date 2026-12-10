extends Node

@onready var fish_texture: Sprite2D = $FishTexture
@onready var list_texture: Array[Texture] = [load("res://assets/fish/fish_blue_outline.png")]

var fish_speed :float = randf_range(50.0, 400.0)
var new_fish := Fish.new(fish_texture,list_texture)

func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	new_fish._move_fish(fish_speed, delta)
	pass
