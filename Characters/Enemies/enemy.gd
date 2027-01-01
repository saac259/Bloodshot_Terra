extends Character
class_name Enemy

@onready var player: CharacterBody2D = Game.player
@onready var navigation_agent: NavigationAgent2D = get_node("NavigationAgent2D")
@onready var path_timer: Timer = get_node("PathTimer")

@export var tutorial_enemy: bool = false
@export var boss_enemy: bool = false
@export var possible_to_grapple: bool = false

@onready var grapple_indicator: AnimatedSprite2D = get_node("GrappleIndicator")
@onready var stun_timer: Timer = get_node("StunTimer")

func _ready() -> void:
	var __ = connect("tree_exited", Callable(get_parent(), "_on_enemy_killed"))

func chase() -> void:
	if not navigation_agent.is_target_reached() and not stunned:
		var vector_to_next_point: Vector2 = navigation_agent.get_next_path_position() - global_position
		var _distance_to_next_point: float = vector_to_next_point.length()
		mov_direction = vector_to_next_point
		
		if vector_to_next_point.x > 0 and animated_sprite.flip_h:
			animated_sprite.flip_h = false
		elif vector_to_next_point.x < 0 and not animated_sprite.flip_h:
			animated_sprite.flip_h = true

func _on_path_timer_timeout() -> void:
	if is_instance_valid(player):
		_get_path_to_player()
	else: 
		path_timer.stop()
		mov_direction = Vector2.ZERO
	
func _get_path_to_player() -> void:
	navigation_agent.target_position = player.position
	
func _become_stunned() -> void:
	if not boss_enemy and not stunned:
		stunned = true
		stun_timer.start()
		mov_direction = Vector2.ZERO
		
func _become_invincible() -> void:
	invincible = true
	
func _become_vulnerable() -> void:
	invincible = false

func _on_grapple_area_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if Game.player.grappling:
				Game.player.grapple_selected_enemy = self
				possible_to_grapple = Game.player.is_grapple_target_valid()
				print("self selected for grapple")
				if possible_to_grapple:
					stunned = true
					mov_direction = Vector2.ZERO
					velocity = Vector2.ZERO
					grapple_indicator.play("grapple indicator")
					print(Game.player.grapple_selected_enemy)
					Game.player.grapple_successful = true
					print("clicked for grapple")
					
func get_smoked() -> void:
	speed_multiplier = 0.5

func _on_stun_timer_timeout() -> void:
	stunned = false
