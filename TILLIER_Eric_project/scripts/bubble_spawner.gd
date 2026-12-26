extends Node2D

signal bubble_created (new_bubble)

@export var _bubble_to_spawn: PackedScene
@onready var spawner_point: Marker2D = $SpawnPoint

func _on_timer_timeout() -> void:
	_spawn_bubble()

## Used to spawn bubbles.
func _spawn_bubble()-> void:
	spawner_point.position = Vector2(randf_range(100.0,1800.0), 1150.0 )
	for bubble in range(3):
		spawner_point.position += Vector2(randf_range(-50.0,50.0), 0 )
		var new_bubble = _bubble_to_spawn.instantiate()
		new_bubble.position = spawner_point.position
		add_child(new_bubble)
		bubble_created.emit(new_bubble)
		await get_tree().create_timer(1).timeout
