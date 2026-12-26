extends Node2D

const MAIN_MENU_SCENE := "res://scenes/main/main.tscn"

@export var speed: float

@onready var credits_music: AudioStreamPlayer2D = $CreditsMusic
@onready var credits_list: Sprite2D = $CreditsList

var hand = load("res://assets/mouse_cursor/hand_point.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_custom_mouse_cursor(hand)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	_move_credits(speed, delta)
	pass

func _move_credits(speed: float, delta: float) -> void:
	credits_list.position += Vector2.UP * speed * delta


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)
	pass # Replace with function body.


