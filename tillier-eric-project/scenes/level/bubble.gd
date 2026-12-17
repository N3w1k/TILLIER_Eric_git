class_name Bubble
extends Node2D

@export var bubble_texture: Array[Texture]
@export var bubble_rotation: float

var bubble_speed: float = randf_range(50.0, 600.0)
var bubble_scale: float = randf_range(0.5,1.5) 

func _ready() -> void:
	scale_bubble(bubble_scale)
	texture_bubble()

	
func _process(_delta: float) -> void:
	rotate_bubble(bubble_speed, bubble_rotation, _delta, )
	move_bubble(bubble_speed, _delta)
	kill_bubble()


func rotate_bubble(speed: float, roration: float, delta) -> void:
	self.rotation += bubble_rotation * bubble_speed * delta


## Move and rotation of the bubble.
func move_bubble(speed: float, delta: float) -> void:
	self.position += transform.x * speed * delta

## Give a random scale to the fish. 
func scale_bubble(scale: float) -> void:
	$BubbleSprite.scale = Vector2.ONE * scale
	$CollisionShape2D.scale  = Vector2.ONE * scale

## Add a random texture to the fish. 
func texture_bubble() -> void: 
	$BubbleSprite.texture = bubble_texture.pick_random()

func kill_bubble() -> void:
	if not get_viewport_rect().grow(200).has_point(global_position):
		queue_free()

## Debug fish.
func debug_bubble() -> void: 	
	var _bubble_stats  := {
		"Texture": $BubbleSprite.texture,
		"ID": self.get_instance_id(),
		"Position": self.position, 
		"Global Position": self.global_position,
		"Scale":  $BubbleSprite.scale,
		"Rotation": self.rotation, 
		"Speed": bubble_speed,
		} 
	print(_bubble_stats)