extends Node2D

const CREDITS_SCENE := "res://scenes/main/credits.tscn"

@export var play_time: float

@onready var score_amount: Label = $ScoreAmount
@onready var timer: Label = $Timer
@onready var ending_score: Label = $EndingScore
@onready var final_amount: Label = $FinalAmount

var global_score: int
var is_playing: bool = true

func _process(delta: float) -> void:
	calculate_play_time(delta)

## Used to update the hud score.
func update_hud_score(fish_score: int) -> int:
	global_score += fish_score
	$ScoreAmount.text = str(global_score)
	return global_score

## Used to calculate current playing time left.
func calculate_play_time(delta: float) -> bool:
	if is_playing == true:
		play_time -= delta
		$Timer.text = str("%d" %play_time)
		if play_time <= 0.0:
			is_playing = false
			$Timer.text = str(0)
			$ScoreAmount.text = str(0)
			$FinalAmount.text = str(global_score)
			ending_score.visible = true
			final_amount.visible = true
			await get_tree().create_timer(5.0).timeout
			get_tree().change_scene_to_file(CREDITS_SCENE)
	return is_playing

## Used to update the playing time.
func update_play_time(time_win: float) -> void:
	play_time += time_win