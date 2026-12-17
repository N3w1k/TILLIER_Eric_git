extends Node2D

const MAIN_MENU_SCENE := "res://scenes/main/main.tscn"
@export var play_time: float

@onready var score_amount: Label = $ScoreAmount
@onready var timer: Label = $Timer

var global_score: int


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	calculate_play_time(delta)
	pass

func update_hud_score(fish_score: int) -> int:
	global_score += fish_score
	$ScoreAmount.text = str(global_score)
	return global_score

func calculate_play_time(delta: float) -> void:
	play_time -= delta
	$Timer.text = str("%d" %play_time)
	if play_time <= 0.0:
		get_tree().change_scene_to_file(MAIN_MENU_SCENE)

func update_play_time(time_win: float) -> void:
	play_time += time_win
