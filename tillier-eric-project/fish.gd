class_name Fish
extends Node2D
## Used for the spawning of fishes.

## Used to give the fish a random speed. 
var fish_speed: float 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
<<<<<<< HEAD
	_texture_fish()
=======
>>>>>>> parent of df6101f ([Update Fish.gd] Coding func _texture_fish)
	_scale_fish()
	_orient_fish()
	_debug_fish()
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_move_fish(fish_speed, _delta)

## Move the fish in his looking direction. 
func _move_fish(speed: float, delta: float) -> void:
	self.position += transform.x * speed * delta

## Orient the fish in a random looking direction depending on his position. 
func _orient_fish () -> void:
	var screen: Rect2 = get_viewport_rect() ## Screen size.
	var angle : float = randf_range(-45.0, 45.0) ## Random angle in degree.
	if self.position.x < screen.position.x:
		self.rotation_degrees = angle
	else:
		self.rotation_degrees = angle + 180.0
		#get_child(0).flip_v = true

## Give a random scale to the fish. 
func _scale_fish () -> void:
<<<<<<< HEAD
	var _fish_scale: float = randf_range(0.5,1.5) ## Random scale. 
	scale = Vector2.ONE * _fish_scale

## Add a random texture to the fish. 
func _texture_fish () -> void: 
	var fish_texture: Array [Texture] = [preload("uid://ckgl2blpa436n")]
	fish_texture.pick_random()
=======
	var _fish_scale: float = randf_range(0.5,2.0) ## Random scale. 
	$FishTexture.scale = Vector2.ONE * _fish_scale

## Add a random texture to the fish. 
func _texture_fish () -> void: 
>>>>>>> parent of df6101f ([Update Fish.gd] Coding func _texture_fish)
	pass

## Debug fish.
func _debug_fish () -> void: 
	## Dictionary of the fish stats.
	var _fish_stats  := {
		"ID": self.get_instance_id(),
		"Position": self.position, 
		"Scale":  $FishTexture.scale,
		"Orientation": self.rotation_degrees,
		"Speed": fish_speed, 
		} 
	print(_fish_stats)
