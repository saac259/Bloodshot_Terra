extends Enemy

@onready var rocket = preload("res://Weapons/launcher_projectile.tscn")

@onready var hitbox: Area2D = get_node("Hitbox")

func _process(_delta: float) -> void:
	hitbox.knockback_direction = velocity.normalized()

func shoot_rocket() -> void:
	var projectile: Area2D = rocket.instantiate()
	get_tree().current_scene.add_child(projectile)
	projectile.launch(global_position + Vector2.DOWN * 12, Vector2.DOWN, 40)
