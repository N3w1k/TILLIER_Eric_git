extends Node2D

@onready var fish_deathzone: Node2D = $FishDeathzone

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect_signal()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func connect_signal() -> void:
	$FishSpawner.fish_created.connect(Fish_to_kill)
	pass

func Fish_to_kill(dead_fish: Fish) -> void:
	$FishDeathzone.fish_entered_in_death_zone.connect(dead_fish.kill_fish)
