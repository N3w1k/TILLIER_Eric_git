extends Node2D

signal fish_created (new_fish)

@export var _fish_to_spawn: PackedScene
@onready var spawner_point: Marker2D = $SpawnerPoint

func _on_timer_timeout() -> void:
	_spawn_fish()

func _spawn_fish()-> void:
	var new_fish = _fish_to_spawn.instantiate() 
	var _side_to_spawn = randi() % 2
	if _side_to_spawn == 0:
		spawner_point.position = Vector2(-100.0, randf_range(200.0,800.0))
		new_fish.position = spawner_point.position
	else:
		spawner_point.position = Vector2(2020.0, randf_range(200.0,800.0))
		new_fish.position = spawner_point.position
	add_child(new_fish)
	fish_created.emit(new_fish)




#var new_fish: BackgroundFish = _fish_to_spawn.instantiate() as BackgroundFish
#signal fish_created (new_fish: BackgroundFish)
