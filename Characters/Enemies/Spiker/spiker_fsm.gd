extends FiniteStateMachine

func _init() -> void:
	_add_state("moving")
	_add_state("shooting")
	_add_state("recovering")
	_add_state("hurt")
	_add_state("dead")


func _ready() -> void:
	set_state(states.moving)
	
func _state_logic(_delta: float) -> void:
	if state == states.moving:
		parent.check_if_player_near()
		if parent.spikes_loaded and parent.near_player:
			parent.can_shoot = true
		parent.chase()
		parent.move()
		
func _get_transition() -> int:
	match state:
		states.moving:
			if parent.can_shoot:
				return states.shooting
		states.shooting:
			if not animation_player.is_playing():
				return states.recovering
		states.recovering:
			if not animation_player.is_playing():
				return states.moving
		states.hurt:
			if not animation_player.is_playing():
				if parent.spikes_loaded:
					return states.moving
				else:
					return states.recovering
	return -1
	
func _enter_state(_previous_state: int, _new_state: int) -> void:
	match _new_state:
		states.moving:
			animation_player.play("move")
		states.shooting:
			parent.can_shoot = false
			parent.spikes_loaded = false
			parent.near_player = false
			animation_player.play("shoot")
		states.recovering:
			parent.spikes_loaded = true
			animation_player.play("recover")
		states.hurt:
			animation_player.play("hurt")
		states.dead:
			animation_player.play("dead")
