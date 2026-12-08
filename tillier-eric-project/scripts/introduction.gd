extends Node2D
##The script is used for casting the introduction at the begining of the game.

## Next scene after the end of the introduction.
@export var target_scene: PackedScene

func _ready() -> void:
	_casting_introduction(target_scene) 

## This function casting the introduction. 
func _casting_introduction(scene: PackedScene) -> void:
	#region Local variables
	var _introduction_music = $IntroductionMusic
	var _target_scene = scene
	var _break_time: int = 2
	var _casting_time: int = 5
	var _casting_list: Array[Sprite2D] = [
		$BlackScreen,
		$ProjectName,
		$HeajLogo,
		$Studiobrand,
	]
	#endregion
	await get_tree().create_timer(_break_time).timeout
	_introduction_music.play()
	await get_tree().create_timer(_break_time).timeout
	for sprite in range(_casting_list.size()):
		_casting_list[sprite].visible = false
		await get_tree().create_timer(_casting_time).timeout
	await get_tree().create_timer(_break_time).timeout
	get_tree().change_scene_to_packed(_target_scene)
