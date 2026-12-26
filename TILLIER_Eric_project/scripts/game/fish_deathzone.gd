extends Node2D

#Used to send the ID of the area entered in the deathzone.
signal fish_entered_in_death_zone(fishID: int)

func _on_up_death_zone_area_entered(area: Area2D) -> void:
	fish_entered_in_death_zone.emit(area.get_instance_id())

func _on_down_death_zone_area_entered(area: Area2D) -> void:
	fish_entered_in_death_zone.emit(area.get_instance_id())

func _on_left_death_zone_area_entered(area: Area2D) -> void:
	fish_entered_in_death_zone.emit(area.get_instance_id())

func _on_right_death_zone_area_entered(area: Area2D) -> void:
	fish_entered_in_death_zone.emit(area.get_instance_id())