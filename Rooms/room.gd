extends Node2D
class_name Room

@export var boss_room: bool = false
@export var lab_room: bool = false
@export var tutorial_room: bool = false
@export var miniboss_room: bool = false
@export var end_room: bool = false

@export var can_branch_side: bool = false
@export var open_side_left: bool = false
@export var open_side_right: bool = false
@export var is_side_room: bool = false

@export var force_offset_right: int = 0
@export var force_offset_up: int = 0

var spawn_wave: int = 0

var room_number: int = 0

const SPAWN_EXPLOSION_SCENE: PackedScene = preload("res://Characters/Enemies/spawn_explosion.tscn")

const ENEMY_SCENES: Dictionary = {
	"FLYING_CREATURE": preload("res://Characters/Enemies/Flying Creature/flying_creature.tscn"),
	"GOBLIN": preload("res://Characters/Enemies/Goblin/goblin.tscn"),
	"CRAWLER": preload("res://Characters/Enemies/Crawler/crawler.tscn"),
	"SPROUTER": preload("res://Characters/Enemies/Sprouter/sprouter.tscn"),
	"LEECH": preload("res://Characters/Enemies/Leech/leech.tscn"),
	"SLIME_BOSS": preload("res://Characters/Enemies/Bosses/slime_boss.tscn"),
	"BIG_CRAWLER_MINIBOSS": preload("res://Characters/Enemies/Big Crawler/big_crawler.tscn"),
	"MECH_BOSS": preload("res://Characters/Enemies/Bosses/broken_mech_boss.tscn")
}

var num_enemies: int
var stunned_enemies: int
var valid_spawn_points: Array = []

@onready var tilemap: TileMap = get_node("TileMap")
@onready var above_tilemap: TileMap = get_node("TileMap2")
@onready var entrance: Node2D = get_node("Entrance")
@onready var side_entrance: Node2D = get_node("SideEntrance")
@onready var door_container: Node2D = get_node("Doors")
@onready var enemy_positions_container: Node2D = get_node("EnemyPositions")
@onready var player_detector: Area2D = get_node("PlayerDetector")
@onready var spawning_timer: Timer = get_node("SpawningTimer")
@onready var spawn_area: Area2D = get_node("SpawnArea")

func _ready() -> void:
	if not tutorial_room:
		num_enemies = enemy_positions_container.get_child_count()
		find_valid_spawn_points()
	if not lab_room:
		Game.player.in_game = true
	if num_enemies == 0 and not lab_room:
		for door in door_container.get_children():
			if not door.opened:
				door.force_closed()
	
func _on_enemy_killed() -> void:
	num_enemies -= 1
	print(num_enemies)
	if num_enemies == 0:
		if tutorial_room:
			_open_doors()
		else:
			if boss_room or miniboss_room:
				Game.player.in_combat = false
				await Game.boss_crystal.boss_crystal_picked_up
				_open_doors()
			else:
				if spawn_wave < 3:
					spawning_timer.start()
					await spawning_timer.timeout
					_spawn_enemies()
				else:
					Game.player.in_combat = false
					_open_doors()
	
func _open_doors() -> void:
	SavedData.safety_room = room_number
	for door in door_container.get_children():
		door.open()
	
func _close_entrance() -> void:
	for door in door_container.get_children():
		door.close()
		
func find_valid_spawn_points() -> void:
	if num_enemies != 0:
		valid_spawn_points.clear()
		#the actual area enemies can spawn in
		var spawn_area_shape: CollisionShape2D = spawn_area.get_node("CollisionShape2D")
		var spawn_area_rect = spawn_area_shape.shape.get_rect()
		for point in tilemap.get_used_cells(0):
			var point_data = tilemap.get_cell_tile_data(0, point)
			if point_data and point_data.get_navigation_polygon(0) != null:
				#finding the point of the tile
				var point_pos = tilemap.to_global(tilemap.map_to_local(point))
				var local_check_point = spawn_area_shape.to_local(point_pos)
				#checking if it is inside the spawn area
				if spawn_area_rect.has_point(local_check_point):
					valid_spawn_points.append(point)

func _move_enemy_markers() -> void:
	if valid_spawn_points.is_empty():
		print("there's no valid spawn points")
		return
	for enemy_position in enemy_positions_container.get_children():
		var random_point = valid_spawn_points.pick_random()
		var random_point_pos = tilemap.to_global(tilemap.map_to_local(random_point))
		enemy_position.global_position = random_point_pos
		
func _spawn_enemies() -> void:
	_move_enemy_markers()
	if spawn_wave < 3:
		spawn_wave += 1
		num_enemies = enemy_positions_container.get_child_count()
		Game.player.in_combat = true
		for enemy_position in enemy_positions_container.get_children():
			var enemy: CharacterBody2D
			if boss_room:
				enemy = ENEMY_SCENES.MECH_BOSS.instantiate()
				SavedData.in_boss_fight = true
			elif miniboss_room:
				enemy = ENEMY_SCENES.BIG_CRAWLER_MINIBOSS.instantiate()
			else:
				var random = randi() % 3
				match SavedData.area:
					0:
						match random:
							0: enemy = ENEMY_SCENES.FLYING_CREATURE.instantiate()
							1: enemy = ENEMY_SCENES.GOBLIN.instantiate()
							2: enemy = ENEMY_SCENES.LEECH.instantiate()
					1:
						match random:
							0: enemy = ENEMY_SCENES.FLYING_CREATURE.instantiate()
							1: enemy = ENEMY_SCENES.CRAWLER.instantiate()
							2: enemy = ENEMY_SCENES.SPROUTER.instantiate()
					2:
						match random:
							0: enemy = ENEMY_SCENES.FLYING_CREATURE.instantiate()
							1: enemy = ENEMY_SCENES.GOBLIN.instantiate()
							2: enemy = ENEMY_SCENES.CRAWLER.instantiate()
			add_child(enemy)
			enemy.global_position = enemy_position.global_position
			
			
			var spawn_explosion: AnimatedSprite2D = SPAWN_EXPLOSION_SCENE.instantiate()
			add_child(spawn_explosion)
			spawn_explosion.global_position = enemy_position.global_position
			
func _on_player_detector_body_entered(body: Node2D) -> void:
	if body == Game.player:
		player_detector.queue_free()
		if num_enemies > 0:
			_close_entrance()
			_spawn_enemies()
		elif lab_room:
			if SavedData.times_upgraded == SavedData.current_chapter - 1:
				_open_doors()
			else:
				return
		elif end_room:
			_close_entrance()
		else:
			_open_doors()
