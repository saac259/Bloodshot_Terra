extends Enemy

const spiker_enemy = preload("res://Characters/Enemies/Spiker/spiker.tscn")

@onready var attack_timer: Timer = get_node("AttackTimer")
	
var room
	
func _ready() -> void:
	room = self.get_parent()
	var __ = connect("tree_exited", Callable(get_parent(), "_on_enemy_killed"))
	
func _on_path_timer_timeout() -> void:
	if is_instance_valid(player) and not stunned:
		_get_path_to_move_away_from_player()
	else:
		path_timer.stop()
		mov_direction = Vector2.ZERO
			
func _get_path_to_move_away_from_player() -> void:
	var dir: Vector2 = (global_position - player.position).normalized()
	navigation_agent.target_position = global_position + dir * 100

func _on_summon_timer_timeout() -> void:
	state_machine.set_state(state_machine.states.summon)

func summon_enemy() -> void:
	var minion = spiker_enemy.instantiate()
	add_sibling(minion)
	minion.global_position = self.global_position
	room.num_enemies += 1
