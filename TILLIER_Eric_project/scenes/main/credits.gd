extends Button

@export var target_scene: PackedScene
@onready var button_sound: AudioStreamPlayer2D = $"../ButtonSound"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_on_pressed)
	pass # Replace with function body.

func _on_pressed() -> void:
	button_sound.play()
	await get_tree().create_timer(0.16).timeout
	get_tree().change_scene_to_packed(target_scene)
