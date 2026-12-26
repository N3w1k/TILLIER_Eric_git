class_name LevelFish
extends Fish
## Class used in the level scene to spawn fish. 

signal fish_killed(fish_score: int)

enum FishType { RED, BLUE, GREEN, ORANGE, PINK, BROWN }

@export var fish_skeleton_texture: Array[Texture]

@onready var fish_dead: AudioStreamPlayer2D = $FishAudioDead
@onready var fish_click: AudioStreamPlayer2D = $FishAudioClic

var fish_hp: float = 10.0 * fish_scale
var fish_score: int
var skeleton_texture: Texture
var is_dead: bool = false

func _ready() -> void:
	texture_fish()
	scale_fish(fish_scale)
	orient_fish(orientation_angle)
	
func _process(_delta: float) -> void:
	move_fish(fish_speed, _delta)
	_take_damage(1)

func _take_damage(damage: int) -> bool:
	var _shape = $CollisionShape2D.get_shape()
	var _zone : Rect2 = _shape.get_rect()
	if is_dead == false:
		if Input.is_action_just_pressed("Hurt_fish") == true and _zone.has_point(get_local_mouse_position()) == true:
			fish_click.play()
			fish_hp -= damage
			if fish_hp <= 0.0:
				fish_killed.emit(fish_score)
				$FishSprite.texture = skeleton_texture
				orient_fish(-90.0)
				fish_speed = fish_speed * fish_scale
				is_dead = true
				fish_dead.play()
				
	return is_dead
	
func texture_fish() -> void:
	match randi() % 6:
		FishType.RED:
			$FishSprite.texture = fish_texture[0]
			fish_score = 10
			skeleton_texture = fish_skeleton_texture[0]
		FishType.BLUE:
			$FishSprite.texture = fish_texture[1]
			fish_score = 20
			skeleton_texture = fish_skeleton_texture[1]
		FishType.GREEN:
			$FishSprite.texture = fish_texture[2]
			fish_score = 30
			skeleton_texture = fish_skeleton_texture[2]
		FishType.ORANGE:
			$FishSprite.texture = fish_texture[3]
			fish_score = 40
			skeleton_texture = fish_skeleton_texture[3]
		FishType.PINK:
			$FishSprite.texture = fish_texture[4]
			fish_score = 50
			skeleton_texture = fish_skeleton_texture[4]	
		FishType.BROWN:
			$FishSprite.texture = fish_texture[5]
			fish_score = 60
			skeleton_texture = fish_skeleton_texture[5]
