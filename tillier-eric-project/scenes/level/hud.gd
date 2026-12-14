extends Node2D

@onready var score_amount: Label = $ScoreAmount

var global_score: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func update_score(fish_score: int) -> int:
	global_score += fish_score
	print("Score: ", global_score)
	$ScoreAmount.text = str(global_score)
	return global_score
