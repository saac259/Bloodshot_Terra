extends Enemy

const projectile_scene = preload("res://Weapons/sprouter_projectile.tscn")

@onready var aim_raycast: RayCast2D = get_node("AimRayCast")
@onready var hitbox: Hitbox = get_node("Hitbox")

var can_shoot: bool = false
var spikes_loaded: bool = true
var near_player: bool = false

var distance_to_player: float

func _process(_delta: float) -> void:
	hitbox.knockback_direction = (player.position - global_position).normalized()

func _on_path_timer_timeout() -> void:
	if is_instance_valid(player) and not stunned:
		distance_to_player = (player.position - global_position).length()
		if distance_to_player >= 50:
			_get_path_to_player()
		else:
			_get_path_below_player()
	else:
		path_timer.stop()
		mov_direction = Vector2.ZERO

func _get_path_below_player() -> void:
	navigation_agent.target_position = player.position + Vector2.DOWN * 16

func check_if_player_near() -> void:
	distance_to_player = (player.position - global_position).length()
	aim_raycast.target_position = player.position - global_position
	aim_raycast.force_raycast_update()
	var direction_to_player = (player.position - global_position).normalized()
	if distance_to_player < 50:
		print("close enough to player")
		if direction_to_player.y < 0:
			print("below player")
			if not aim_raycast.is_colliding():
				print("not colliding with player")
				near_player = true

func _shoot_crystals() -> void:
	for i in 3:
		var projectile: Area2D = projectile_scene.instantiate()
		get_tree().current_scene.add_child(projectile)
		projectile.launch(global_position, Vector2.UP.rotated(deg_to_rad(-45 + (i * 45))), 200)
