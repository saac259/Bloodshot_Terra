extends Hitbox

var enemy_exited: bool = false

var direction: Vector2 = Vector2.ZERO
var rocket_speed: int = 0

var target_player: bool = false

@export var stunning: bool = false

@onready var animated_sprite: AnimatedSprite2D

func launch(initial_position: Vector2, dir: Vector2, speed: int) -> void:
	animated_sprite = get_node("AnimatedSprite2D")
	if target_player:
		animated_sprite.play("rocket")
	else:
		animated_sprite.play("dropped")
	position = initial_position
	direction = dir
	knockback_direction = dir
	rocket_speed = speed
	
	rotation += dir.angle() + PI / 4
	
func _physics_process(delta: float) -> void:
	position += direction * rocket_speed * delta
	if rocket_speed >= 10 and not target_player:
		rocket_speed -= 1

func _process(_delta: float) -> void:
	if not target_player:
		if rocket_speed < 10:
			rocket_speed = 0
			target_player = true
			direction = Vector2.UP
			rotation = 0
			var target_dir = (Game.player.position - global_position).normalized()
			set_collision_mask_value(2, true)
			set_collision_mask_value(4, true)
			launch(position, target_dir, 100)

func _on_body_exited(_body: Node2D) -> void:
	if not enemy_exited:
		enemy_exited = true
		set_collision_mask_value(1, true)
		set_collision_mask_value(3, true)

func _collide(body: Node2D) -> void:
	if enemy_exited:
		if body == null or not body.has_method("take_damage"):
			queue_free()
		else:
			body.take_damage(damage, knockback_direction, knockback_force)
		queue_free()
