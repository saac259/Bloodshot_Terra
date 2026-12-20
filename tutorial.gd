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
			await text_box.display_text_array(["Hello and welcome to the HyperIntelligent Robot Training Course!", "Here, you will learn about the inhabitants of our world.", "Some of these inhabitants are dangerous and must be exterminated.", "Firstly, start moving around!", "Use WASD to move and navigate yourself to the next room via that door."])
			Game.player.movement_allowed = true
			tutorial_room._open_doors()
		2:
			await text_box.display_text_array(["if you see this something is working very well"])
		3:
			await text_box.display_text_array([])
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
