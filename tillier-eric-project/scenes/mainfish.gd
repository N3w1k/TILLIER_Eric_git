extends Node2D

var fish: = Fish.new()
@onready var lis: Array[Texture] = [load("res://assets/fish/fish_blue_outline.png")]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fish._texture_fish(lis)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
