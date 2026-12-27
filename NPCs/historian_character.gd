extends CharacterBody2D

#antea the historian

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")

var dialogue_exhausted: bool = false
var player_inside: bool = false

var chapter_1_dialogue: Array = ["Don't bother me. I'm very busy.", "I'm a historian. Very important job, or it used to be.", "They never issue us those history books... I might have to write one."]
var chapter_2_dialogue: Array = ["You've been outside. Found anything useful?", "I need artifacts to understand the past.", "But upper command never gives any, so I'll be relying on you for info.", "If you find anything, that would be great."]
var chapter_3_dialogue: Array = ["Apparently you're heading into that green valley.", "Should find plenty of things that point to the past.", "Artifacts from the Ruins are so limited.", "So far, all I know is there was once harmony between the tribes.", "I'll ask that engineer for help, he can probably design some tool..."]
var chapter_4_dialogue: Array = ["So far I've deciphered some parts of these artifacts.", "The war was declared by the Red tribe, because the Blue tribe wronged them...", "The Green tribe stayed neutral and retreated into the valley...", "But what could the Blue tribe have done to warrant war?"]
var chapter_5_dialogue: Array = ["Some of these artifacts have graffiti cursing the Blue tribe...", "I can't really make it out, but it talks about experiments.", "Perhaps those experiments were disliked by the public?", "I should have enough info for a history book soon..."]
var all_dialogue: Array = [chapter_1_dialogue, chapter_2_dialogue, chapter_3_dialogue, chapter_4_dialogue, chapter_5_dialogue]
var exhausted_dialogue: Array = ["Writing a history book... ...I'll need artifacts...", "I doubt upper command would give us anything useful.", "The tribes were once in harmony... ...what broke it?", "Surely it couldn't have been that egregious...", "When it is complete, I'll give everyone a copy."]

var return_dialogue: Array = ["Still don't bother me.", "Go get those artifacts.", "Have you got any new info?", "I wonder what past blue aliens did to start a war...", "I'll be done writing soon..."]

func _ready() -> void:
	animation_player.play("idle")

func _process(_delta: float) -> void:
	if SavedData.current_chapter > 5:
		self.hide()
	else:
		self.show()
		
func _on_nearby_area_body_entered(body: Node2D) -> void:
	if body == Game.player:
		player_inside = true

func _on_nearby_area_body_exited(body: Node2D) -> void:
	if body == Game.player:
		player_inside = false

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if SavedData.current_chapter > 5:
		return
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed and player_inside:
			if not Game.text_box.in_use:
				if not dialogue_exhausted:
					if SavedData.first_try:
						await Game.text_box.display_text_array(all_dialogue[SavedData.current_chapter - 1])
					else:
						await Game.text_box.display_text_array([return_dialogue[SavedData.current_chapter - 1]])
					dialogue_exhausted = true
				if dialogue_exhausted and SavedData.first_try:
					await Game.text_box.display_text_array([exhausted_dialogue[SavedData.current_chapter - 1]])
