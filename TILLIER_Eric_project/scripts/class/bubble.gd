class_name Bubble
extends Node2D

signal bubble_exploded(time_win: int)

@export var bubble_texture: Array[Texture]
#@export var bubble_rotation: float

@onready var bubble_explode: AudioStreamPlayer2D = $BubbleAudioExplode
@onready var bubble_click: AudioStreamPlayer2D = $BubbleAudioClic

var bubble_speed: float = randf_range(50.0, 600.0)
var bubble_scale: float = randf_range(0.5,1.5) 
var bubble_hp: float = 1 * bubble_scale 
var time_win: float = 1.0 * bubble_scale

func _ready() -> void:
	scale_bubble(bubble_scale)
	texture_bubble()
	debug_bubble()
	
func _process(_delta: float) -> void:
	#rotate_bubble(bubble_speed, bubble_rotation, _delta, )
	move_bubble(bubble_speed, _delta)
	kill_bubble()
	_take_damage(1)

#func rotate_bubble(_speed: float, _rotation: float, delta) -> void:
	#self.rotation += bubble_rotation * bubble_speed * delta

## Move and rotation of the bubble.
func move_bubble(speed: float, delta: float) -> void:
	self.position += Vector2.UP * speed * delta

## Give a random scale to the fish. 
func scale_bubble(_scale: float) -> void:
	$BubbleSprite.scale = Vector2.ONE * scale
	$CollisionShape2D.scale  = Vector2.ONE * scale

## Add a random texture to the fish. 
func texture_bubble() -> void: 
	$BubbleSprite.texture = bubble_texture.pick_random()

func kill_bubble() -> void:
	if not get_viewport_rect().grow(200).has_point(global_position):
		queue_free()

func _take_damage(damage: int) -> void:
	var _shape = $CollisionShape2D.get_shape()
	var _zone : Rect2 = _shape.get_rect()
	if Input.is_action_just_pressed("Hurt_fish") == true and _zone.has_point(get_local_mouse_position()) == true:
		bubble_click.play()
		bubble_hp -= damage
		if bubble_hp <= 0.0:
			bubble_explode.play()
			$BubbleSprite.visible = false
			await get_tree().create_timer(1.23).timeout
			bubble_exploded.emit(time_win)
			queue_free()

## Debug bubble.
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
