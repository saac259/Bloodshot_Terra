extends Node2D

@onready var tutorial_room: Node2D = get_node("TutorialRoom")
@onready var tutorial_timer: Timer = get_node("TutorialTimer")
@onready var text_box: Node2D = get_node("UI/NewTextBox")

var tutorial_step: int = 0
var experienced_death: bool = false

func _ready() -> void:
	Game.player.in_game = false
	Game.player.stunned = true
	Game.player.invincible = true
	if SavedData.doing_tutorial:
		experienced_death = true
		tutorial_step = 8
		tutorial_timer.wait_time = 1
		print("after death")
	else:
		SavedData.doing_tutorial = true
		print("first time")
	await test()

func test() -> void:
	await text_box.display_text_array(["this is some moderately long text as a test", "if you are seeing this the textbox clicking is working", "i dont know what else to say bro"])
	await test_2()
	
func test_2() -> void:
	var answer = await text_box.ask_question("can you input no")
	await text_box.display_text_array(["so your answer to if you could answer no was...", ("...%s? I give up." % answer)])

func _on_tutorial_timer_timeout() -> void:
	pass
