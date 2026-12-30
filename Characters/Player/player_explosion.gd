extends Node2D

@export var upgraded: bool = false

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")
@onready var hitbox: Hitbox = get_node("Hitbox")

func explode() -> void:
	if not animation_player.is_playing():
		if SavedData.explosion_upgrade:
			hitbox.damage = 5
			animation_player.play("big_explode")
		else:
			hitbox.damage = 4
			animation_player.play("small_explode")
