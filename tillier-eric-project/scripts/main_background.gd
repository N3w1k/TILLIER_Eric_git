extends Node2D

@onready var main_background_music: AudioStreamPlayer2D = $MainBackgroundMusic

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	main_background_music.play()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
