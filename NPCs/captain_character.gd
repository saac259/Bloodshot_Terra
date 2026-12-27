extends CharacterBody2D

#captain ferrus

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")

var dialogue_exhausted: bool = false
var player_inside: bool = false

var chapter_1_dialogue: Array = ["Don't talk to me, robot.", "I deserve better. I deserve a strong squad of brave soldiers.", "But I guess I have to fill you in on your mission.", "There are wild, uncontrolled robots. Your mission is to destroy them.", "To get to them, you'll have to fight through many enemies."]
var chapter_2_dialogue: Array = ["Well, I guess you did quite well and destroyed that thing.", "Don't get me wrong. I still want a squad of soldiers. But you're not half bad.", "Upper command has found some signs of red alien activity.", "Your mission is to investigate and neutralise them all."]
var chapter_3_dialogue: Array = ["Good job. That red captain must have been hard to beat.", "Upper command has decided that we need to advance more.", "You'll be heading into a new area: the Valley.", "We have very little data on it. Only one robot has safely returned before.", "Your main goal is to scout around and gather data.", "If you find an authority of the green aliens, negotiate with them."]
var chapter_4_dialogue: Array = ["Unfortunate that we couldn't get them on our side. Still, well done.", "Upper command has gotten wind of another powerful figure.", "Completely obsessed with money, and a spineless coward.", "But, he has a strong influence on his clients, and we could use that.", "They're currently blocking our soldiers' way through the Valley.", "Your goal is to get him and his clients out of our way."]
var chapter_5_dialogue: Array = ["Nicely done. Upper command is very pleased with our progress.", "We'll be marching into the red City soon. They want you to clear the way.", "With the upgrades you've got, their soldiers should be no challenge.", "If you can, track down their general. Be careful, she is extremely powerful."]
var chapter_6_dialogue: Array = ["Some of our soldiers arrested that historian girl while you were away.", "I'm getting worried, and the engineer definitely is.", "Upper command still hasn't answered my questions regarding her.", "Anyway, our soldiers can't seem to get into the red castle.", "They say the crystal barrier around it is impenetrable.", "Your goal is to get in and defeat whoever is keeping it up.", "There's sightings of an old red alien near that barrier."]
var chapter_7_dialogue: Array = ["So. The red King is dead. Upper command has gone silent.", "They haven't given any info about that historian girl.", "My prison guard friends say she was arrested for treason.", "I don't think she'd ever do that...", "This whole thing has me feeling uneasy."]
var all_dialogue: Array = [chapter_1_dialogue, chapter_2_dialogue, chapter_3_dialogue, chapter_4_dialogue, chapter_5_dialogue, chapter_6_dialogue, chapter_7_dialogue]
var exhausted_dialogue: Array = ["Go now, leave me alone.", "Get some info out of them if you can.", "We want them on our side if possible.", "Use any means necessary.", "Save your strongest tools for her.", "Perhaps he has info on who maintains it.", "I suppose there's nothing to do but use that final Boss Crystal..."]

var return_dialogue: Array = ["Get back out there, robot.", "Go out, good luck with that captain.", "Go out, good luck with scouting.", "Do your best to get the path clear.", "Watch out for their general.", "Find a way past that barrier. I believe in you.", "This text shouldn't ever be seen..."]

func _ready() -> void:
	animation_player.play("idle")

func _on_nearby_area_body_entered(body: Node2D) -> void:
	if body == Game.player:
		player_inside = true

func _on_nearby_area_body_exited(body: Node2D) -> void:
	if body == Game.player:
		player_inside = false

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed and player_inside:
			if not Game.text_box.in_use:
				if not dialogue_exhausted:
					if SavedData.first_try:
						await Game.text_box.display_text_array(all_dialogue[SavedData.current_chapter - 1])
						dialogue_exhausted = true
					else:
						await Game.text_box.display_text_array([return_dialogue[SavedData.current_chapter - 1]])
				if dialogue_exhausted and SavedData.first_try:
					await Game.text_box.display_text_array([exhausted_dialogue[SavedData.current_chapter - 1]])
