class_name Fish
extends Node
##This class will be used for the fishes.

@export var fish_direction: Vector2
@export var fish_speed: float
@export var fish_angle: float

func _ready() -> void:
	_orient_fish()
	pass


func _process(_delta: float) -> void:
	_move_fish(fish_direction, fish_angle, fish_speed, _delta)


func _move_fish(direction: Vector2, angle: float, speed: float, delta: float) -> void:
	self.position += direction.rotated(angle) * speed * delta


func _orient_fish () -> Vector2:
	var screen: Rect2 = get_viewport_rect()
	if self.position < screen.position.x:
		fish_direction = Vector2.RIGHT
		self.flip_h = false
	if self.position > screen.end.x:
		fish_direction = Vector2.LEFT
		self.flip_h = true
	return fish_direction


	#var margin := new_drop.margin
	#print("Drop of type %s has margin %d" % [new_drop.get_class(), margin])
	#new_drop.global_position.x = randf_range(screen.position.x + margin, screen.end.x - margin)
