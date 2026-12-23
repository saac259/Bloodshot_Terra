extends CharacterBody2D
#character node variables
const HIT_EFFECT_SCENE: PackedScene = preload("res://Characters/hit_effect.tscn")

@export var invincible: bool = false

const FRICTION: float = 0.15

@export var max_hp: int
@export var hp: int

@export var acceleration: int = 40
@export var max_speed: int = 100

@export var stunned: bool = false

@onready var state_machine: Node = get_node("FiniteStateMachine")
@onready var body: AnimatedSprite2D = get_node("body")
@onready var head: AnimatedSprite2D = get_node("Body parts/head")

var mov_direction: Vector2 = Vector2.ZERO

#player node variables
const DUST_SCENE: PackedScene = preload("res://Characters/Player/dust.tscn")

enum{UP, DOWN}

var current_weapon: Node2D

const red_speed: int = 120
const blue_speed: int = 100

@export var red: bool = false
@export var in_game: bool = false

@export var in_combat: bool = false

@onready var weapons: Node2D = get_node("Weapons")
@onready var dust_position: Marker2D = get_node("DustPosition")

@onready var player_explosion: Node2D = get_node("PlayerExplosion")

@export var swimming: bool = false

@export var grappling: bool = false
@export var grapple_successful: bool = false
@export var grapple_selected_enemy: Node2D

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")
@onready var charge_particles: GPUParticles2D = get_node("ChargeParticles")

var movement_states = []
var attack_states = []
var switch_states = []

@export var attack_allowed: bool = true
@export var movement_allowed: bool = true
@export var abilities_allowed: bool = true

@export var flying: bool = false

@onready var grapple_hitbox: Hitbox = get_node("GrappleHitbox")
@onready var grapple_raycast: RayCast2D = get_node("GrappleRaycast")


#starting functions
func _init() -> void:
	Game.player = self
	
func _ready() -> void:
	reset_values()
	if in_game:
		if SavedData.num_floor <= SavedData.safety_floor:
			SaveFile.fetch_tools()
			SaveFile.save_tools([])
	_restore_previous_state()
	movement_states = [state_machine.states.idle, state_machine.states.move, state_machine.states.swimming, state_machine.states.hurt]
	attack_states = [state_machine.states.idle, state_machine.states.move]
	switch_states = [state_machine.states.idle, state_machine.states.move, state_machine.states.swimming]

func _restore_previous_state() -> void:
	self.max_hp = SavedData.max_hp
	self.hp = SavedData.hp
	for weapon in SavedData.weapons:
		weapon = weapon.duplicate()
		weapon.hide()
		weapon.position = Vector2.ZERO
		weapons.add_child(weapon)
		weapon.on_floor = false
	current_weapon = weapons.get_child(SavedData.equipped_weapon_index)
	current_weapon.show()

#physics
func _physics_process(_delta: float) -> void:
	move_and_slide()
	velocity = lerp(velocity, Vector2.ZERO, FRICTION)
	
func move() -> void:
	mov_direction = mov_direction.normalized()
	velocity += mov_direction * acceleration
	velocity = velocity.limit_length(max_speed)

func _process(_delta: float) -> void:
	reset_values()
	if not swimming:
		var mouse_direction: Vector2 = (get_global_mouse_position() - global_position).normalized()
		update_robot_direction(mouse_direction)
		if current_weapon.get_index() != 0 or current_weapon.ranged_weapon:
			current_weapon.move(mouse_direction)
		else:
			if current_weapon.animation_player.current_animation != "charge":
				update_weapon_dir(mouse_direction)
			elif current_weapon.charge_particles.emitting:
				current_weapon.tween_to_mouse(mouse_direction)

func update_robot_direction(mouse_direction: Vector2) -> void:
	#turns the robot's body and head
	if mouse_direction.y < 0:
		body.animation = "idle_away"
		#robot facing away from camera
		if mouse_direction.x < -0.5:
			head.animation = "back left"
		elif mouse_direction.x < 0.5:
			head.animation = "back centre"
		else:
			head.animation = "back right"
	else:
		body.animation = "idle_facing"
		#robot facing towards camera
		if mouse_direction.x < -0.5:
			head.animation = "front left"
		elif mouse_direction.x < 0.5:
			head.animation = "front centre"
		else:
			head.animation = "front right"

func update_weapon_dir(mouse_direction: Vector2) -> void:
	#turns the robot's arm (which is technically a weapon)
	if not current_weapon.animation_player.is_playing():
		current_weapon.hitbox.knockback_direction = mouse_direction
		if mouse_direction.y < 0:
			if mouse_direction.x < -0.5:
				current_weapon.set_dir(90, -1, 1)
			elif mouse_direction.x < 0.5:
				current_weapon.set_dir(135, -1, 1)
			else:
				current_weapon.set_dir(180, -1, 1)
		else:
			if mouse_direction.x < -0.5:
				current_weapon.set_dir(0, -1, 1)
			elif mouse_direction.x < 0.5:
				current_weapon.set_dir(-45, -1, 1)
			else:
				current_weapon.set_dir(-90, -1, 1)
		
#damaging stuff
func take_damage(dam: int, dir: Vector2, force: int) -> void:
	if not invincible:
		if state_machine.state != state_machine.states.hurt and state_machine.state != state_machine.states.dead:
			_spawn_hit_effect() 
			self.hp -= dam
			SavedData.hp = hp
			if hp <= 0:
				die()
			if hp > 0:
				state_machine.set_state(state_machine.states.hurt)
				velocity += dir * force
			else:
				state_machine.set_state(state_machine.states.dead)
				velocity += dir * force * 1.5

func hp_drain(amount: int) -> void:
	if not SavedData.doing_tutorial:
		_spawn_hit_effect() 
		self.hp -= amount
		SavedData.hp = hp
		if hp <= 0:
			die()

func die() -> void:
	if SavedData.doing_tutorial:
		SceneTransistor.start_transition_to("res://tutorial.tscn")
		SavedData.reset_data()
	else:
		SaveFile.save_currency()
		SceneTransistor.start_transition_to("res://pre_game_area.tscn")
		SavedData.reset_data()

func set_hp(new_hp: int) -> void:
	hp = clamp(new_hp, 0, max_hp)
	emit_signal("hp_changed", new_hp)

func _spawn_hit_effect() -> void:
	var hit_effect: Sprite2D = HIT_EFFECT_SCENE.instantiate()
	add_child(hit_effect)

#inputs for different states
func get_input() -> void:
	if movement_allowed and not stunned:
		get_movement_input()
	if attack_allowed:
		get_attack_input()
	if abilities_allowed:
		get_switch_input()

func get_movement_input() -> void:
	mov_direction = Vector2.ZERO
	if state_machine.state in movement_states:
		if Input.is_action_pressed("down"):
			mov_direction += Vector2.DOWN
		if Input.is_action_pressed("up"):
			mov_direction += Vector2.UP
		if Input.is_action_pressed("left"):
			mov_direction += Vector2.LEFT
		if Input.is_action_pressed("right"):
			mov_direction += Vector2.RIGHT

func get_attack_input() -> void:
	if state_machine.state in attack_states:
		if not current_weapon.is_busy():
			if Input.is_action_just_released("previous_weapon"):
				_switch_weapon(UP)
			elif Input.is_action_just_released("next_weapon"):
				_switch_weapon(DOWN)
			elif Input.is_action_just_pressed("throw") and current_weapon.get_index() != 0:
				_drop_weapon()
		current_weapon.get_input()

func get_switch_input() -> void:
	if state_machine.state in switch_states:
		if Input.is_action_pressed("swim"):
			state_machine.set_state(state_machine.states.swim_transition)
		if state_machine.state != state_machine.states.swimming:
			if Input.is_action_just_pressed("explode") and not animation_player.current_animation == "explode_charge":
				animation_player.play("explode_charge")
			elif Input.is_action_just_released("explode"):
				if animation_player.is_playing() and animation_player.current_animation == "explode_charge":
					animation_player.play("RESET")
				elif charge_particles.emitting:
					state_machine.set_state(state_machine.states.explode)
			if Input.is_action_pressed("grapple"):
				state_machine.set_state(state_machine.states.grapple)

func _switch_weapon(direction: int) -> void:
	var index: int = current_weapon.get_index()
	var mouse_direction: Vector2 = (get_global_mouse_position() - global_position).normalized()
	update_robot_direction(mouse_direction)
	if current_weapon.get_index() != 0 or current_weapon.ranged_weapon:
		current_weapon.move(mouse_direction)
	else:
		if current_weapon.animation_player.current_animation != "charge":
			update_weapon_dir(mouse_direction)
		elif current_weapon.charge_particles.emitting:
			current_weapon.tween_to_mouse(mouse_direction)
	if direction == UP:
		index -= 1
		if index < 0:
			index = weapons.get_child_count() - 1
	else:
		index += 1
		if index > weapons.get_child_count() - 1:
			index = 0
			
	current_weapon.hide()
	current_weapon = weapons.get_child(index)
	current_weapon.show()
	SavedData.equipped_weapon_index = index

func pick_up_weapon(weapon: Node2D) -> void:
	SavedData.weapons.append(weapon.duplicate())
	SavedData.equipped_weapon_index = weapons.get_child_count()
	weapon.get_parent().call_deferred("remove_child", weapon)
	weapons.call_deferred("add_child", weapon)
	weapon.set_deferred("owner", weapons)
	current_weapon.hide()
	current_weapon.cancel_attack()
	current_weapon = weapon
	current_weapon.on_floor = false

func _drop_weapon() -> void:
	SavedData.weapons.remove_at(current_weapon.get_index() - 1)
	var weapon_to_drop: Node2D = current_weapon
	_switch_weapon(UP)
	weapons.call_deferred("remove_child", weapon_to_drop)
	get_parent().call_deferred("add_child", weapon_to_drop)
	weapon_to_drop.set_owner(get_parent())
	weapon_to_drop.on_floor = true
	await weapon_to_drop.tree_entered
	weapon_to_drop.show()
	
	var throw_dir: Vector2 = (get_global_mouse_position() - position).normalized()
	weapon_to_drop.interpolate_pos(position, position + throw_dir * 50)

func cancel_attack() -> void:
	reset_values()
	current_weapon.cancel_attack()

func switch_camera() -> void:
	var main_scene_camera: Camera2D = get_parent().get_node("Camera2D")
	main_scene_camera.position = position
	main_scene_camera.make_current()
	#get_node("Camera2D").current = false

func dash() -> void:
	var mouse_direction: Vector2 = (get_global_mouse_position() - global_position).normalized()
	max_speed = 400
	mov_direction = mouse_direction * 30
	velocity += mov_direction * acceleration
	
func reset_values() -> void:
	apply_speed()
	
func apply_speed() -> void:
	if red:
		max_speed = red_speed + SavedData.speed_upgrade
	else:
		max_speed = blue_speed + SavedData.speed_upgrade
	if swimming:
		max_speed = 150
		
func start_swimming() -> void:
	swimming = true
	
func stop_swimming() -> void:
	swimming = false

func start_explosion() -> void:
	player_explosion.explode()

func become_invincible() -> void:
	invincible = true
	
func become_mortal() -> void:
	if not SavedData.doing_tutorial:
		invincible = false

func slow_time() -> void:
	Engine.time_scale = 0.5
	print("time slowed")

func reset_time() -> void:
	Engine.time_scale = 1.0
	print("time resetted")

func set_grapple_knockback() -> void:
	grapple_hitbox.knockback_direction = (get_global_mouse_position() - global_position).normalized()

func is_grapple_target_valid() -> bool:
	if grapple_selected_enemy == null:
		return false
	else:
		grapple_raycast.target_position = grapple_selected_enemy.position - global_position
		grapple_raycast.force_raycast_update()
		if not grapple_raycast.is_colliding():
			return true
		else:
			return false
