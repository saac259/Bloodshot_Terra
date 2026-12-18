extends Node2D

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")

func explode() -> void:
	if not animation_player.is_playing():
		animation_player.play("explode")
