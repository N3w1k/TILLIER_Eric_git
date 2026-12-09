class_name Fish
extends Node2D
##This class will be used for the fishes.

var fish_direction: Vector2
var fish_speed: float = randf_range(50.0, 400.0)
var fish_angle: float = randf_range(-1.0, 1.0)


func _ready() -> void:
	_orient_fish()
	pass


func _process(_delta: float) -> void:
	_move_fish(fish_direction, fish_angle, fish_speed, _delta)


func _move_fish(direction: Vector2, angle: float, speed: float, delta: float) -> void:
	self.position += direction.rotated(angle) * speed * delta


func _orient_fish () -> void:
	var screen: Rect2 = get_viewport_rect()
	var direction: Vector2
	if self.position.x < screen.position.x:
		direction = Vector2.RIGHT 
		$FishTexture.flip_h = false
	if self.position.x > screen.end.x:
		direction = Vector2.LEFT 
		$FishTexture.flip_h = true
	fish_direction = direction
