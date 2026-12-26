extends Node2D

func _ready() -> void:
	connect_signal()

#Used to connect signal needed at the beginning of the scene. 
func connect_signal() -> void:
	$FishSpawner.fish_created.connect(fish_to_kill)

#Used to connect the signal from deathzone to fish.
func fish_to_kill(dead_fish: Fish) -> void:
	$FishDeathzone.fish_entered_in_death_zone.connect(dead_fish.kill_fish)
