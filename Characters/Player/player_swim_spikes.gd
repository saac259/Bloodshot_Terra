extends Node2D

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")

func spike_up() -> void:
	animation_player.play("spike_up")
