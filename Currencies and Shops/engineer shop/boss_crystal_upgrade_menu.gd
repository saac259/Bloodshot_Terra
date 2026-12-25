extends Node2D

func _leave_boss_crystal_upgrades() -> void:
	SavedData.times_upgraded += 1
	SaveFile.save_permanent_upgrades()
	SaveFile.save_currency()
	SavedData.reset_data()
	SavedData.fetch_data()
	SceneTransistor.start_transition_to("res://pre_game_area.tscn")


func _on_health_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if SavedData.boss_crystal >= 1:
				SavedData.boss_crystal = 0
				SavedData.health_upgrade += 2
				_leave_boss_crystal_upgrades()

func _on_strength_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if SavedData.boss_crystal >= 1:
				SavedData.boss_crystal = 0
				SavedData.damage_upgrade += 1
				_leave_boss_crystal_upgrades()

func _on_speed_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if SavedData.boss_crystal >= 1:
				SavedData.boss_crystal = 0
				SavedData.speed_upgrade += 5
				_leave_boss_crystal_upgrades()
