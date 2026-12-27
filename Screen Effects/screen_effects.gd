extends Node2D

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")

@export var special_effect_playing: bool = false

func _ready() -> void:
	Game.player.dead_screen_effect.connect(dead_screen_effect)
	Game.player.hurt_screen_effect.connect(hurt_screen_effect)
	Game.player.grapple_screen_effect.connect(grapple_screen_effect)

func dead_screen_effect() -> void:
	animation_player.play("dead")
	
func hurt_screen_effect() -> void:
	animation_player.play("hurt")

func grapple_screen_effect() -> void:
	animation_player.play("grapple")

func _process(_delta: float) -> void:
	if not animation_player.is_playing() and not special_effect_playing:
		if Game.player.red:
			animation_player.play("red")
		else:
			animation_player.play("blue")
	
