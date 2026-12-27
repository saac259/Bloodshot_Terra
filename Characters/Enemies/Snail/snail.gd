extends Enemy

const MIN_DISTANCE_TO_PLAYER: int = 60

var distance_to_player: float = 100

@onready var hitbox: Hitbox = get_node("Hitbox")

func _process(_delta: float) -> void:
	distance_to_player = (player.position - global_position).length()
	print(distance_to_player)
	hitbox.knockback_direction = velocity.normalized()
