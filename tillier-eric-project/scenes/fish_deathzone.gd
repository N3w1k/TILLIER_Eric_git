extends Node2D



signal fish_entered_in_death_zone(fishID: int)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_up_death_zone_area_entered(area: Area2D) -> void:
	print("signal send")
	fish_entered_in_death_zone.emit(area.get_instance_id())


func _on_down_death_zone_area_entered(area: Area2D) -> void:
	print("signal send")
	fish_entered_in_death_zone.emit(area.get_instance_id())


func _on_left_death_zone_area_entered(area: Area2D) -> void:
	print("signal send")
	fish_entered_in_death_zone.emit(area.get_instance_id())


func _on_right_death_zone_area_entered(area: Area2D) -> void:
	print("signal send")
	fish_entered_in_death_zone.emit(area.get_instance_id())
