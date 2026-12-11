extends Node2D

@onready var spawner_left_timer: Timer = $SpawnerLeftTimer
@onready var spawner_left_point: Marker2D = $SpawnerLeftPoint
@onready var spawner_left_zone: Sprite2D = $SpawnerLeftZone

@export var fish_to_spawn: PackedScene 


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(spawner_left_point.position)
	print(spawner_left_point.global_position)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func spawn_fish(fish_to_spawn: PackedScene) -> void:
	var new_fish: BackgroundFish = fish_to_spawn.instantiate() as BackgroundFish
	new_fish.position = spawner_left_point.position
	add_child(new_fish)
	print(new_fish.position)
	print(new_fish.global_position)
	pass

#func spawn_fish(fish_to_spawn: PackedScene) -> void:
	#var new_fish: BackgroundFish = fish_to_spawn.instantiate() as BackgroundFish
	#add_child(new_fish)
	#new_fish.global_position = spawner_left_point.position
	#print(new_fish.position)
	#print(new_fish.global_position)
	#pass




func _on_spawner_left_timer_timeout() -> void:
	spawn_fish(fish_to_spawn)
	pass # Replace with function body.
