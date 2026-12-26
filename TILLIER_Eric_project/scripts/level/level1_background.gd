extends Node2D

@onready var fish_deathzone: Node2D = $FishDeathzone
@onready var hud: Node2D = $Hud

func _ready() -> void:
	connect_signal()

#Used to connect all the signal at the begining of the scene.
func connect_signal() -> void:
	$FishSpawner.fish_created.connect(fish_to_kill)
	$FishSpawner.fish_created.connect(update_score)
	$BubbleSpawner.bubble_created.connect(update_time)

#Connect signal from deathzone to fish to despwan.
func fish_to_kill(dead_fish: Fish) -> void:
	$FishDeathzone.fish_entered_in_death_zone.connect(dead_fish.kill_fish)

#Connect signal from fish to hud to update score.
func update_score(new_fish: Fish) -> void:
	new_fish.fish_killed.connect($Hud.update_hud_score)

#Connect signal from bubble to hud to update play time.
func update_time(new_bubble: Bubble) -> void:
	new_bubble.bubble_exploded.connect($Hud.update_play_time)
