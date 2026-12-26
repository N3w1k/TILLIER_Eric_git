extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect_signal()

func connect_signal() -> void:
	$FishSpawner.fish_created.connect(Fish_to_kill)

func Fish_to_kill(dead_fish: Fish) -> void:
	$FishDeathzone.fish_entered_in_death_zone.connect(dead_fish.kill_fish)
