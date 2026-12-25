extends Node2D

func _on_health_pressed() -> void:
	if SavedData.boss_crystal >= 1:
		SavedData.boss_crystal = 0
		SavedData.health_upgrade += 2
		_leave_boss_crystal_upgrades()


func _on_speed_pressed() -> void:
	if SavedData.boss_crystal >= 1:
		SavedData.boss_crystal = 0
		SavedData.speed_upgrade += 5
		_leave_boss_crystal_upgrades()


func _on_damage_pressed() -> void:
	if SavedData.boss_crystal >= 1:
		SavedData.boss_crystal = 0
		SavedData.damage_upgrade += 1
		_leave_boss_crystal_upgrades()


func _leave_boss_crystal_upgrades() -> void:
	SaveFile.save_permanent_upgrades()
	SaveFile.save_currency()
	SavedData.reset_data()
	SavedData.fetch_data()
	SceneTransistor.start_transition_to("res://pre_game_area.tscn")
