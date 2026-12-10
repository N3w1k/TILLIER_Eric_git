class_name Fish
extends Node2D

@onready var fish_texture1: Sprite2D = $FishTexture

## List of fishes texture.
@export var fish_texture: Array[Texture]

## Used to give the fish a random speed. 
var fish_speed: float = randf_range(50.0, 400.0) 


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_texture_fish(fish_texture)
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
		$FishTexture.flip_v = true


## Give a random scale to the fish. 
func _scale_fish () -> void:
	var _fish_scale: float = randf_range(0.5,1.5) ## Random scale. 
	$FishTexture.scale = Vector2.ONE * _fish_scale


## Add a random texture to the fish. 
func _texture_fish (list: Array) -> void: 
	fish_texture1.texture = list.pick_random()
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
