extends Node2D

func _ready() -> void:
	SaveFile.fetch_chapter_completions()
	if SavedData.just_finished_tutorial:
		SaveFile.set_first_try(true)
		SavedData.just_finished_tutorial = false
	SavedData.fetch_data()
	SavedData.reset_data() 
	SaveFile.fetch_safe_area()
