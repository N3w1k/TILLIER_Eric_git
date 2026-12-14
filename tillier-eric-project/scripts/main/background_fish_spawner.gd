extends Node2D

signal fish_created (new_fish: BackgroundFish)

@onready var _spawner_point: Marker2D = $SpawnerPoint

func _on_timer_timeout() -> void:
	_spawn_fish()

func _spawn_fish() -> void:
	var _fish_to_spawn = preload("uid://cb4pso07s2swy")
	var new_fish: BackgroundFish = _fish_to_spawn.instantiate() as BackgroundFish
	var _side_to_spawn = randi() % 2
	if _side_to_spawn == 0:
		_spawner_point.position = Vector2(-100.0, randf_range(200.0,800.0))
		new_fish.position = _spawner_point.position
	else:
		_spawner_point.position = Vector2(2020.0, randf_range(200.0,800.0))
		new_fish.position = _spawner_point.position
	add_child(new_fish)
	fish_created.emit(new_fish)
