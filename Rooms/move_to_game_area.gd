extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body == Game.player and SavedData.current_chapter < 7:
		SaveFile.fetch_safe_area()
		SceneTransistor.start_transition_to("res://game.tscn")
