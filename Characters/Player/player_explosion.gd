extends Node2D

@export var upgraded: bool = false

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")

func explode() -> void:
	if not animation_player.is_playing():
		if SavedData.explosion_upgrade:
			pass
			#big explosion
		else:
			animation_player.play("explode")
			#make smaller
