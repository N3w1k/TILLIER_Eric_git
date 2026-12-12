extends Node2D
##The script is used for casting the introduction at the begining of the game.

func _ready() -> void:
	_casting_introduction() 


## This function casting the introduction. 
func _casting_introduction() -> void:
	#region Local variables
	var _introduction_music = $IntroductionMusic
	var _break_time: float = 2.0 
	var _casting_time: float = 5.0
	var _next_scene: PackedScene = preload("uid://c6o8q51v43xlw")
	var _casting_list: Array[Sprite2D] = [
		$BlackScreen,
		$ProjectName,
		$HeajLogo,
		$StudioBrand,
	]
	#endregion

	await get_tree().create_timer(_break_time).timeout
	_introduction_music.play()
	await get_tree().create_timer(_break_time).timeout

	for sprite in range(_casting_list.size()):
		remove_child(_casting_list[sprite])
		await get_tree().create_timer(_casting_time).timeout
	await get_tree().create_timer(_break_time).timeout
	get_tree().change_scene_to_packed(_next_scene)
