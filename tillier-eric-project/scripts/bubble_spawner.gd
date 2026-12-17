extends Node2D

signal bubble_created (time)

@export var _bubble_to_spawn: PackedScene
@export var time: float 
@onready var spawner_point: Marker2D = $SpawnerPoint

func _on_timer_timeout() -> void:
	_spawn_bubble()

## Used to spawn fish.
func _spawn_bubble()-> void:
	var new_bubble = _bubble_to_spawn.instantiate()
	var _side_to_spawn = randi() % 2
	spawner_point.position = Vector2(randf_range(100.0,1800.0), 1150.0 )
	new_bubble.position = spawner_point.position
	add_child(new_bubble)
	bubble_created.emit(time)
