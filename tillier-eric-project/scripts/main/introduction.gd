extends Node2D
##Used for casting the introduction at the begining of the game.

@onready var background_list: Array[Sprite2D] = [
		$BlackScreen,
		$ProjectName,
		$HeajLogo,
		$StudioBrand,
		$GameName,
	]

## This function is used to set time between each backgrounds.
func _on_timer_timeout() -> void:
	background_list.front().queue_free()
	background_list.pop_front()
	if background_list.is_empty() == true:
		get_tree().change_scene_to_packed(preload("uid://c6o8q51v43xlw"))
