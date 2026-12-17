extends Node2D

@onready var fish_deathzone: Node2D = $FishDeathzone
@onready var hud: Node2D = $Hud

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect_signal()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func connect_signal() -> void:
	$FishSpawner.fish_created.connect(Fish_to_kill)
	$FishSpawner.fish_created.connect(Update_score)
	$BubbleSpawner.bubble_created.connect(Update_time)
	

func Fish_to_kill(dead_fish: Fish) -> void:
	$FishDeathzone.fish_entered_in_death_zone.connect(dead_fish.kill_fish)

func Update_score(new_fish: Fish) -> void:
	new_fish.fish_killed.connect($Hud.update_score)
	


