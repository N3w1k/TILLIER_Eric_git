extends Node2D

@onready var fish_deathzone: Node2D = $FishDeathzone

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var fish_to_kill:= BackgroundFish
	await get_tree().create_timer(5).timeout
	$FishDeathzone.fish_entered_in_death_zone.connect(fish_to_kill.kill_fish)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


#func connect_signals(fish_to_kill: BackgroundFish) -> void:
	#$FishDeathzone.fish_entered_in_death_zone.connect(fish_to_kill.kill_fish)
	#pass
