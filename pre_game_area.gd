extends Node2D

func _ready() -> void:
	SavedData.fetch_data()
	SavedData.reset_data() 
	SaveFile.fetch_safe_area()
	SaveFile.fetch_chapter_completions()
