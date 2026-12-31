extends Node2D

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")

func show_aura(red: bool) -> void:
	if red:
		animation_player.play("red aura")
	else:
		animation_player.play("blue aura")
