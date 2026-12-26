extends Control

var hand = load("res://assets/mouse_cursor/hand_point.png")

func _ready() -> void:
	Input.set_custom_mouse_cursor(hand) #Changing the cursor image.
