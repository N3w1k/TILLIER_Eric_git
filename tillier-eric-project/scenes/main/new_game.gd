extends Button

@export var target_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_on_pressed()
	pass # Replace with function body.

func _on_pressed() -> void:
	get_tree().change_scene_to_packed(target_scene)
