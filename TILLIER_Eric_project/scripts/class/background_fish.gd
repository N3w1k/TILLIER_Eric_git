class_name BackgroundFish
extends Fish

@export var sound_list: Array[AudioStreamPlayer2D]

var has_fled: bool = false

func _ready() -> void:
	texture_fish()
	scale_fish(fish_scale)
	orient_fish(orientation_angle)
	#debug_fish()

func _process(_delta: float) -> void:
	move_fish(fish_speed, _delta)
	_flee_player()

## Used to make fishes flee the mouse cursor.
func _flee_player() -> bool:
	var _shape = $CollisionShape2D.get_shape()
	var _zone : Rect2 = _shape.get_rect()
	if _zone.has_point(get_local_mouse_position()) == true and has_fled == false:
		self.rotation_degrees += 180.0
		fish_speed = fish_speed * 2 
		sound_list.pick_random().play()
		if  $FishSprite.flip_v == true:
			$FishSprite.flip_v = false
		else:
			$FishSprite.flip_v = true
		has_fled = true
	return has_fled
