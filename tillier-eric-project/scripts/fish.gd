class_name Fish
extends Area2D
## Used for the spawning of fishes.

## List of fishes texture.
@export var fish_texture: Array[Texture]

## Used to give the fish a random speed. 
var fish_speed: float = randf_range(50.0, 400.0) 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_texture_fish()
	_scale_fish()
	_orient_fish()
	_debug_fish()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_move_fish(fish_speed, _delta)



## Move the fish in his looking direction. 
func _move_fish(speed: float, delta: float) -> void:
	self.position += transform.x * speed * delta


## Orient the fish in a random looking direction depending on his position. 
func _orient_fish() -> void:
	var screen: Rect2 = get_viewport_rect() ## Screen size.
	var angle : float = randf_range(-10.0, 10.0) ## Random angle in degree.
	if self.global_position.x < screen.position.x:
		self.rotation_degrees = angle
	else:
		self.rotation_degrees = angle + 180.0
		$FishSprite.flip_v = true


## Give a random scale to the fish. 
func _scale_fish() -> void:
	var fish_scale: float = randf_range(0.5,1.5) ## Random scale. 
	$FishSprite.scale = Vector2.ONE * fish_scale
	$CollisionShape2D.scale  = Vector2.ONE * fish_scale


## Add a random texture to the fish. 
func _texture_fish() -> void: 
	$FishSprite.texture = fish_texture.pick_random()
	pass


func kill_fish(fishID: int) -> void:
	if get_instance_id() == fishID:
		queue_free()


## Debug fish.
func _debug_fish () -> void: 
	## Dictionary of the fish stats.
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
