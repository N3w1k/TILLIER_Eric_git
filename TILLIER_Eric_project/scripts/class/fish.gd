class_name Fish
extends Node2D

@export var fish_texture: Array[Texture]

var fish_speed: float = randf_range(50.0, 600.0)
var fish_scale: float = randf_range(0.5,1.5) 
var orientation_angle : float = randf_range(-10.0, 10.0) 

## Move the fish in his looking direction. 
func move_fish(speed: float, delta: float) -> void:
	self.position += transform.x * speed * delta

## Orient the fish in a random looking direction depending on his position. 
func orient_fish(angle: float) -> void:
	var _screen: Rect2 = get_viewport_rect() 
	if self.global_position.x < _screen.position.x:
		self.rotation_degrees = angle
	else:
		self.rotation_degrees = angle + 180.0
		$FishSprite.flip_v = true

## Give a random scale to the fish. 
func scale_fish(_scale: float) -> void:
	$FishSprite.scale = Vector2.ONE * scale
	$CollisionShape2D.scale  = Vector2.ONE * scale

## Add a random texture to the fish. 
func texture_fish() -> void: 
	$FishSprite.texture = fish_texture.pick_random()

func kill_fish(fishID: int) -> void:
	if get_instance_id() == fishID:
		queue_free()

## Debug fish.
func debug_fish() -> void: 	
	var _fish_stats  := {
		"Texture": $FishSprite.texture,
		"ID": self.get_instance_id(),
		"Position": self.position, 
		"Global Position": self.global_position,
		"Scale":  $FishSprite.scale,
		"Orientation": self.rotation_degrees, 
		"Speed": fish_speed,
		} 
	print(_fish_stats)
