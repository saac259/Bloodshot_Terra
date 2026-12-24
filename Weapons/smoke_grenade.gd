extends Area2D

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")
@onready var smoke_timer: Timer = get_node("SmokeTimer")

var direction: Vector2 = Vector2.ZERO
var grenade_speed: int = 0

func launch(initial_position: Vector2, dir: Vector2, speed: int) -> void:
	position = initial_position
	direction = dir
	grenade_speed = speed
	rotation += dir.angle() + PI / 4
	
func _physics_process(_delta: float) -> void:
	position += direction * grenade_speed
	if grenade_speed > 10:
		grenade_speed -= 10
	
func _process(_delta: float) -> void:
	if grenade_speed < 10:
		grenade_speed = 0
		animation_player.play("explode")
	
func start_smoke() -> void:
	animation_player.play("smoke")
	smoke_timer.start()

func _on_smoke_timer_timeout() -> void:
	animation_player.play("smoke_fade")

func _on_body_entered(body: Node2D) -> void:
	if body != null and body.has_method("get_smoked"):
		body.get_smoked()
