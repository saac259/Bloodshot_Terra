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
	if state == states.idle or state == states.move or state == states.swimming or state == states.hurt or state == states.grapple:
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
		states.swim_transition:
			if parent.swimming:
				animation_player.play("stop_swimming")
			else:
				animation_player.play("start_swimming")
		states.swimming:
			animation_player.play("move_swimming")
		states.grapple:
			animation_player.play("grapple")
			parent.grapple_successful = false
			print("started grapple")
		states.grapple_exit:
			if parent.grapple_successful:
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
