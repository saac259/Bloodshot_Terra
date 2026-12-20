extends Node2D

@onready var tutorial_room: Node2D = get_node("TutorialRoom")
@onready var tutorial_timer: Timer = get_node("TutorialTimer")
@onready var text_box: Node2D = get_node("UI/NewTextBox")

var tutorial_step: int = 0
var experienced_death: bool = false

func _ready() -> void:
	Game.player.in_game = false
	Game.player.invincible = true
	Game.player.movement_allowed = false
	Game.player.attack_allowed = false
	Game.player.abilities_allowed = false
	tutorial_step = SavedData.tutorial_step
	dialogue_and_modifiers()
	
func dialogue_and_modifiers() -> void:
	tutorial_step += 1
	match tutorial_step:
		1:
			await text_box.display_text_array(["Hello and welcome to the HyperIntelligent Robot Training Course!", "This textbox system was highly inspired by Hollow Knight / Silksong.", "The text printing animation can be skipped by clicking the textbox.", "Here, you will learn about the inhabitants of our world.", "Some of these inhabitants are dangerous and must be exterminated.", "Firstly, start moving around!", "Use WASD to move and navigate yourself to the next room via that door."])
			Game.player.movement_allowed = true
			tutorial_room._open_doors()
		2:
			await text_box.display_text_array(["Your arm carries a blade, which is a great weapon.", "Practice swinging it by clicking your left mouse button.", "The weapon also has a charge attack.", "Hold down left click until the weapon is fully charged, then release.", "Practice your attack and charge attack until you are satisfied.", "Then, come through the door for the next lesson."])
			Game.player.movement_allowed = true
			Game.player.attack_allowed = true
			tutorial_room._open_doors()
		
		3:
			await text_box.display_text_array(["The reason you are armed is simple. We have enemies.", "These enemies range from wild animals to creatures similar to us.", "No matter what, do not forget that all enemies are dangerous.", "Some may appear passive and docile, but do not be deceived.", "Strike them down first, before they strike you down.", "In this simulation you cannot be harmed, but practice dodging anyways.", "Some simulated enemies will now be spawned."])
			Game.player.movement_allowed = true
			Game.player.attack_allowed = true
			tutorial_room.tutorial_spawn_enemy(tutorial_room.ENEMY_SCENES.CRAWLER)
			tutorial_room.tutorial_spawn_enemy(tutorial_room.ENEMY_SCENES.FLYING_CREATURE)
			tutorial_room.tutorial_spawn_enemy(tutorial_room.ENEMY_SCENES.GOBLIN)
		4:
			await text_box.display_text_array([])
		
		5:
			await text_box.display_text_array([])
		
		6:
			await text_box.display_text_array([])
		
		7:
			await text_box.display_text_array([])
		
		8:
			await text_box.display_text_array([])
		
		9:
			await text_box.display_text_array([])
		
		10:
			await text_box.display_text_array([])
