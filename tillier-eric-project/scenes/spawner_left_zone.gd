extends Node2D
@onready var spawner_left_timer: Timer = $SpawnerLeftTimer


@export var fish_to_spawn: PackedScene 


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func spawn_fish(fish_to_spawn: PackedScene) -> void:
	var new_fish: BackgroundFish = fish_to_spawn.instantiate() as BackgroundFish
	self.add_child(new_fish)
	new_fish.position = $SpawnerLeftPoint.position
	pass






func _on_spawner_left_timer_timeout() -> void:
	spawn_fish(fish_to_spawn)
	pass # Replace with function body.
