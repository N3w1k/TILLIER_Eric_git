class_name Fish
extends Node2D
##This class will be used for the fishes.

var fish_direction: Vector2
@export var fish_speed: float
@export var fish_angle: float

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
		direction = Vector2.RIGHT * 5
		$FishTexture.flip_h = false
	if self.position.x > screen.end.x:
		direction = Vector2.LEFT * 5
		$FishTexture.flip_h = true
	fish_direction = direction



#func _orient_fish () -> Vector2:
	#var screen: Rect2 = get_viewport_rect()
	#var direction: Vector2
	#if self.position.x < screen.position.x:
		#direction = Vector2.RIGHT * 5
		#$FishTexture.flip_h = false
	#if self.position.x > screen.end.x:
		#direction = Vector2.LEFT * 5
		#$FishTexture.flip_h = true
	#fish_direction = direction
	#return fish_direction
