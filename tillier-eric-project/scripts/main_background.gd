extends Node2D

@onready var fish_deathzone: Node2D = $FishDeathzone

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func connect_signals() -> void:
	$FishDeathzone.fish_entered_in_death_zone.connect()
	pass
