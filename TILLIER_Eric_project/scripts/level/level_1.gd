extends Control

var target = load("res://assets/mouse_cursor/target_round_b.png")

func _ready() -> void:
	Input.set_custom_mouse_cursor(target)
