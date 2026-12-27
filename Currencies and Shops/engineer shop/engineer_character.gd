extends Node2D

#aerarius the engineer

@export var shop_mode: bool = false

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")

var player_inside: bool = false

var chapter_1_dialogue: Array = ["Welcome to our base of operations!", "I'm the engineer in this squad, I'll fix ya up if you break.", "Captain over there seems grumpy, and that girl is our historian.", "She's always awfully busy with those scrolls...", "Anyways! I'll help ya out however I can."]
var chapter_2_dialogue: Array = ["Great stuff! And you have a boss crystal!", "The boss crystal can be used to upgrade you, I think.", "That machine next to me should break it and power you up.", "In theory, the powerup should be permanent.", "Oh, and don't forget. Always talk to me before using the machine.", "I have the key to the safety lock on it."]
var chapter_3_dialogue: Array = ["Doing well! You can now upgrade yourself with that boss crystal.", "It's been some time since you got shipped here for me to assemble...", "But I still don't know these people's names!", "They're both so silent and busy with their own stuff...", "Sometimes it gets a bit lonely, but I'll manage.", "I'll unlock the upgrade machine now."]
var chapter_4_dialogue: Array = ["Something happened while you were gone.", "That historian girl, she asked me for some help.", "She wanted me to make an artifact scanning machine.", "It was pretty easy to make, barely took any materials.", "She was super happy for a moment, then went back to being serious.", "Ah well, at least I'm getting some social interaction.", "I'll unlock the upgrade machine now."]
var chapter_5_dialogue: Array = ["I finally got to speak with the captain!", "His communicator thing with you broke down and he asked me to fix it.", "He looked so anxious to get back to advising you.", "When you first got shipped here, I don't think he liked robots at all.", "But now, I think he's warming up to you.", "He was livid when I told him the repairs would take 5 whole minutes.", "I'll unlock the upgrade machine now."]
var chapter_6_dialogue: Array = ["They arrested her. The historian. I never even asked for her name.", "Some soldiers came in while you were gone.", "They said she was a member of an old rebellion, ages ago.", "I don't believe a word of it. But I couldn't do anything.", "The captain has asked for more info, but he says he's getting nothing.", "They even took that book she was nearly done writing.", "I guess I'll unlock the upgrade machine now."]
var chapter_7_dialogue: Array = ["Wow. It's over.", "The war should be over, but we've gotten no new orders.", "There is still no info about her. The captain has heard rumours, and that's it.", "At the very least, we're all safe now that the war has ended.", "I guess there's no harm in using the upgrade machine one last time."]
var all_dialogue: Array = [chapter_1_dialogue, chapter_2_dialogue, chapter_3_dialogue, chapter_4_dialogue, chapter_5_dialogue, chapter_6_dialogue, chapter_7_dialogue]

var shop_dialogue: Array = ["I can make you some tools, it'll just cost some Animas.", "They'll be very helpful during combat."]

var return_dialogue: Array = ["I repaired you. Good luck out there!", "Good luck out there! That boss crystal upgrade should help!", "Keep going! You'll make it through that valley.", "Come on, get back out there! I know you can do it!", "You've got this. I believe in you.", "After all this, should we try freeing her ourselves..?", "This text shouldn't ever be seen..."]


func _ready() -> void:
	shop_mode = SavedData.engineer_shop_mode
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
				if shop_mode:
					if SavedData.current_chapter < 7:
						await Game.text_box.display_text_array(shop_dialogue)
						SceneTransistor.start_transition_to("res://Currencies and Shops/engineer shop/tool_shop_menu.tscn")
				else:
					if SavedData.first_try:
						await Game.text_box.display_text_array(all_dialogue[SavedData.current_chapter - 1])
					else:
						await Game.text_box.display_text_array([return_dialogue[SavedData.current_chapter - 1]])
					shop_mode = true
					SavedData.engineer_shop_mode = true
					return
