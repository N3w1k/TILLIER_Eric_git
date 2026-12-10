class_name BackgroundFish
extends Fish

var speed: float = randf_range(50.0, 600.0) 
@export var sound_list: Array[AudioStreamPlayer2D]

func _ready() -> void:
	_texture_fish()
	_scale_fish()
	_orient_fish()
	_debug_fish()


func _process(_delta: float) -> void:
	_move_fish(speed,_delta)
	_flee_player()

## Used to make fishes flee the mouse cursor.
func _flee_player() -> void:
	var shape = $CollisionShape2D.get_shape()
	var zone : Rect2 = shape.get_rect()
	if zone.has_point(get_local_mouse_position()) == true:
		self.rotation_degrees += 180
		speed = speed * 1.5
		sound_list.pick_random().play()
		if  $FishSprite.flip_v == true:
			$FishSprite.flip_v = false
		else:
			$FishSprite.flip_v = true




#func _flee_player() -> void:
	#var shape = $CollisionShape2D.get_shape()
	#var zone : Rect2 = shape.get_rect()
	#if zone.has_point(get_local_mouse_position()) == true and $FishSprite.flip_v == false:
		#self.rotation_degrees += 180
		#$FishSprite.flip_v = true
		#speed = speed * 1.5
		#sound_list.pick_random().play()
	#elif zone.has_point(get_local_mouse_position()) == true and $FishSprite.flip_v == true:
		#self.rotation_degrees += 180
		#$FishSprite.flip_v = false
		#speed = speed * 1.5
		#sound_list.pick_random().play()
