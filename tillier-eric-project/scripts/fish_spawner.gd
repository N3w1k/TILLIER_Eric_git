extends Node2D

@onready var spawner_left_timer: Timer = $SpawnerLeftTimer
@onready var spawner_rigth_timer: Timer = $SpawnerRigthTimer
@onready var spawner_left_point: Marker2D = $SpawnerLeftPoint
@onready var spawner_rigth_point: Marker2D = $SpawnerRigthPoint

@export var fish_to_spawn: PackedScene 

var left_spawn = false
var rigth_spawn = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(spawner_left_point.position)
	print(spawner_left_point.global_position)
	print("Startvalue left point : ", left_spawn)
	#print(rigth_spawn)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func spawn_fish(fish_to_spawn: PackedScene, left_spawn: bool, right_spawn: bool) -> void:
	var new_fish: BackgroundFish = fish_to_spawn.instantiate() as BackgroundFish
	var i_left_spawn = left_spawn
	var i_rigth_spawn = rigth_spawn
	if i_left_spawn == true :
		spawner_left_point.position = Vector2(spawner_left_point.position.x, randf_range(200.0,800.0)) 
		new_fish.position = spawner_left_point.position
		add_child(new_fish)
	elif i_rigth_spawn == true:
		spawner_rigth_point.position = Vector2(spawner_rigth_point.position.x, randf_range(200.0,800.0)) 
		new_fish.position = spawner_rigth_point.position
		add_child(new_fish)

	print(new_fish.position)
	print(new_fish.global_position)
	pass


func _on_spawner_left_timer_timeout() -> void:
	left_spawn = true 
	spawn_fish(fish_to_spawn, left_spawn, rigth_spawn)
	left_spawn = false


func _on_spawner_rigth_timer_timeout() -> void:
	rigth_spawn = true
	spawn_fish(fish_to_spawn, left_spawn, rigth_spawn)
	rigth_spawn = false
