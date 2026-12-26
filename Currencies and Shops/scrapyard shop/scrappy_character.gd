extends Node2D

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")

var bought_out: bool = false

func _ready() -> void:
	animation_player.play("idle")


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if not bought_out:
				await Game.text_box.display_text_array(["Hey! You! Come over here!", "I have some fuel for sale, for a great price too!", "20 Opuls for some fuel, how 'bout that?"])
				await Game.text_box.ask_question("Purchase the fuel?")
				var answer = Game.text_box.answer
				if answer and SavedData.per_run_currency >= 20:
					bought_out = true
					Game.player.hp += 5
					SavedData.per_run_currency -= 20
				else:
					Game.text_box.display_text_array(["Please? I really need the money.", "Without good sales, I won't make rent next cycle!"])
			else:
				Game.text_box.display_text_array(["I'm all out of fuel here, after selling it to you.", "Next time we meet, I'll probably be restocked."])
