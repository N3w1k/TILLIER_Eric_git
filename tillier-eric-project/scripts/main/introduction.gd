extends Node2D
##Used for casting the introduction at the begining of the game.

@onready var black_screen: Sprite2D = $BlackScreen
@onready var project_name: Sprite2D = $ProjectName
@onready var heaj_logo: Sprite2D = $HeajLogo
@onready var studio_brand: Sprite2D = $StudioBrand

var _background_list: Array[Sprite2D] = [
	black_screen, 
	project_name, 
	heaj_logo, 
	studio_brand,
	]

func _ready() -> void:
	_debug()



## This function casting the introduction. 
func _casting_introduction(backgrounds: Array[Sprite2D]) -> void:
	remove_child(backgrounds.front())
	backgrounds.pop_front()
	if backgrounds.is_empty() == true:
		get_tree().change_scene_to_packed(preload("uid://c6o8q51v43xlw"))
	

## This function is used to set time between each backgrounds.
func _on_timer_timeout() -> void:
	_casting_introduction(_background_list)
	_debug()
	pass # Replace with function body.


func _debug() -> void:
	print(_background_list)
	print(_background_list.front())
	print(_background_list.pop_front())
