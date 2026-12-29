extends FiniteStateMachine

func _init() -> void:
	_add_state("idle")
	_add_state("move")
	_add_state("grapple")
	_add_state("grapple_exit")
	_add_state("explode")
	_add_state("swim_transition")
	_add_state("swimming")
	_add_state("hurt")
	_add_state("dead")
	
func _ready() -> void:
	set_state(states.idle)
	
func _state_logic(_delta: float) -> void:
	parent.get_input()
	parent.move()
	
func _get_transition() -> int:
	match state:
		states.idle:
			if parent.velocity.length() > 10:
				return states.move
		states.move:
			if parent.velocity.length() < 10:
				return states.idle
		states.explode:
			if not animation_player.is_playing():
				return states.hurt
		states.swim_transition:
			if not animation_player.is_playing():
				if parent.swimming:
					return states.swimming
				else:
					return states.idle
		states.grapple:
			if not animation_player.is_playing():
				return states.grapple_exit
		states.grapple_exit:
			if not animation_player.is_playing():
				return states.idle
		states.hurt:
			if not animation_player.is_playing():
				return states.idle
	return -1
	
func _enter_state(_previous_state: int, new_state: int) -> void:
	match new_state:
		states.idle:
			animation_player.play("idle")
		states.move:
			animation_player.play("move")
		states.explode:
			animation_player.play("explode")
			parent.player_explosion.explode()
			parent.hp_drain(3)
		states.swim_transition:
			if parent.swimming:
				animation_player.play("stop_swimming")
			else:
				animation_player.play("start_swimming")
				parent.hp_drain(2)
		states.swimming:
			animation_player.play("move_swimming")
		states.grapple:
			parent.hp_drain(1)
			parent.grapple_successful = false
			parent.grappling = true
			print("started grapple")
			animation_player.play("grapple")
		states.grapple_exit:
			parent.grappling = false
			if parent.grapple_successful and parent.grapple_selected_enemy.possible_to_grapple:
				var tween: Tween = create_tween()
				tween.set_ease(Tween.EASE_IN)
				if SavedData.grapple_upgrade:
					tween.set_trans(Tween.TRANS_QUART)
				else: 
					tween.set_trans(Tween.TRANS_CUBIC)
				tween.tween_property(parent, "global_position", parent.grapple_selected_enemy.global_position, 0.5)
				animation_player.play("successful_grapple")
				print("successful grapple")
			else:
				animation_player.play("failed_grapple")
				print("failed grapple")
		states.hurt:
			animation_player.play("hurt")
			parent.cancel_attack()
		states.dead:
			animation_player.play("dead")
			parent.cancel_attack()

func set_permitted_states() -> void:
	parent.movement_states = [states.idle, states.move, states.hurt, states.swimming]
	parent.attack_states = [states.idle, states.move]
	parent.switch_states = [states.idle, states.move, states.swimming]
