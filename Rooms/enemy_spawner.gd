extends Node2D

const SPAWN_EXPLOSION_SCENE: PackedScene = preload("res://Characters/Enemies/spawn_explosion.tscn")

const ENEMY_SCENES: Dictionary = {
	"FLYING_CREATURE": preload("res://Characters/Enemies/Flying Creature/flying_creature.tscn"),
	"GOBLIN": preload("res://Characters/Enemies/Goblin/goblin.tscn"),
	"CRAWLER": preload("res://Characters/Enemies/Crawler/crawler.tscn"),
	"SPROUTER": preload("res://Characters/Enemies/Sprouter/sprouter.tscn"),
	"LEECH": preload("res://Characters/Enemies/Leech/leech.tscn"),
	"SPIKER": preload("res://Characters/Enemies/Spiker/spiker.tscn"),
	"SNAIL": preload("res://Characters/Enemies/Snail/snail.tscn"),
	"LAUNCHER": preload("res://Characters/Enemies/Launcher/launcher.tscn"),
	"SHEPHERD": preload("res://Characters/Enemies/Shepherd/shepherd.tscn"),
	"SLIME_BOSS": preload("res://Characters/Enemies/Bosses/slime_boss.tscn"),
	"BIG_CRAWLER_MINIBOSS": preload("res://Characters/Enemies/Big Crawler/big_crawler.tscn"),
	"MECH_BOSS": preload("res://Characters/Enemies/Bosses/broken_mech_boss.tscn")
}

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")

func _ready() -> void:
	animation_player.play("spawn_enemy")

func spawn_random_enemy() -> void:
	var enemy
	var random = randi() % 4
	match SavedData.area:
		0:
			match random:
				0: enemy = ENEMY_SCENES.FLYING_CREATURE.instantiate()
				1: enemy = ENEMY_SCENES.CRAWLER.instantiate()
				2: enemy = ENEMY_SCENES.LEECH.instantiate()
				3: enemy = ENEMY_SCENES.FLYING_CREATURE.instantiate()
		1:
			match random:
				0: enemy = ENEMY_SCENES.SPIKER.instantiate()
				1: enemy = ENEMY_SCENES.SHEPHERD.instantiate()
				2: enemy = ENEMY_SCENES.SPROUTER.instantiate()
				3: enemy = ENEMY_SCENES.SNAIL.instantiate()
		2:
			match random:
				#red soldier
				#other red robot
				0: enemy = ENEMY_SCENES.LAUNCHER.instantiate()
				1: enemy = ENEMY_SCENES.GOBLIN.instantiate()
				2: enemy = ENEMY_SCENES.CRAWLER.instantiate() #replace with red soldier
				3: enemy = ENEMY_SCENES.SNAIL.instantiate() #replace with a diff red robot
	add_sibling(enemy)
	enemy.global_position = self.global_position
			
	var spawn_explosion: AnimatedSprite2D = SPAWN_EXPLOSION_SCENE.instantiate()
	add_sibling(spawn_explosion)
	spawn_explosion.global_position = self.global_position
