extends Control

var purchased_items: Array = []

func _on_crossbow_pressed() -> void:
	var crossbow = PreloadedScenes.crossbow.resource_path
	if SavedData.per_save_currency >= 15 and not purchased_items.has(crossbow):
		SavedData.per_save_currency -= 15
		purchased_items.append(crossbow)

func _on_safety_beacon_pressed() -> void:
	var beacon = PreloadedScenes.safety_beacon.resource_path
	SaveFile.fetch_safe_area()
	if SavedData.per_save_currency >= 50 and not purchased_items.has(beacon) and not SavedData.has_saved:
		SavedData.per_save_currency -= 50
		purchased_items.append(beacon)

func _on_sg_launcher_pressed() -> void:
	var launcher = PreloadedScenes.smoke_grenade_launcher.resource_path
	if SavedData.per_save_currency >= 10 and not purchased_items.has(launcher):
		SavedData.per_save_currency -= 10
		purchased_items.append(launcher)

func _on_exit_pressed() -> void:
	SaveFile.save_tools(purchased_items)
	SaveFile.save_currency()
	SavedData.reset_data()
	SavedData.fetch_data()
	SceneTransistor.start_transition_to("res://pre_game_area.tscn")
