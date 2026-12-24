extends Weapon

const GRENADE_SCENE: PackedScene = preload("res://Weapons/smoke_grenade.tscn")

func shoot(offset: int) -> void:
	var grenade: CharacterBody2D = GRENADE_SCENE.instantiate()
	get_tree().current_scene.add_child(grenade)
	grenade.launch(global_position, Vector2.LEFT.rotated(deg_to_rad(rotation_degrees + offset)), 200)
