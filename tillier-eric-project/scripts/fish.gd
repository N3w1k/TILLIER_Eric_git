class_name Fish
extends Sprite2D

var fish_speed: float  
#var fish_sprite_2d: Sprite2D
var fish_texture: Array[Texture] 

## Function called at the creation of the object.
func _init(i_sprite_2d: Sprite2D, i_fish_texture: Array) -> void:
	#fish_speed = i_fish_speed
	##fish_sprite_2d = i_sprite_2d
	fish_texture = i_fish_texture
	_texture_fish(i_sprite_2d,i_fish_texture)
	_scale_fish()
	_orient_fish()
	_debug_fish()


## Move the fish in his looking direction. 
@warning_ignore("unused_parameter")
func _move_fish(speed: float, delta: float) -> void:
	self.position += transform.x * fish_speed * delta


## Orient the fish in a random looking direction depending on his position. 
func _orient_fish () -> void:
	var screen: Rect2 = get_viewport_rect() 
	var angle : float = randf_range(-45.0, 45.0)
	if self.position.x < screen.position.x:
		$FishTexture.rotation_degrees = angle
	else:
		self.rotation_degrees = angle + 180.0
		$FishTexture.flip_v = true


## Give a random scale to the fish. 
func _scale_fish () -> void:
	var _fish_scale: float = randf_range(0.5,1.5) ## Random scale. 
	self.scale = Vector2.ONE * _fish_scale


## Add a random texture to the fish. 
func _texture_fish (_node_sprite: Sprite2D, _fish_texture: Array) -> void: 
	_node_sprite.Texture = _fish_texture.pick_random()
	pass


## Debug fish.
func _debug_fish () -> void: 
	## Dictionary of the fish stats.
	var _fish_stats  := {
		"Texture": $FishTexture.texture,
		"ID": self.get_instance_id(),
		"Position": self.position, 
		"Scale":  $FishTexture.scale,
		"Orientation": self.rotation_degrees,
		"Speed": fish_speed, 
		} 
	print(_fish_stats)
