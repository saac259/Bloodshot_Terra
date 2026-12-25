extends Node2D

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")

var player_inside: bool = false

var filler_dialogue: Array = ["Preparing for your first mission?", "Got some experience of what's out there?", "Entering that new area, with the green aliens?", "Fought through some vines and flowers?", "You're heading straight for the red city, right?", "Are you really confronting their king? Wow.", "So... it's all over? Why are we all still here?"]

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
				await Game.text_box.display_text_array([filler_dialogue[SavedData.current_chapter - 1], "I can make you some tools, it'll just cost some Animas.", "They'll be very helpful during combat."])
				SceneTransistor.start_transition_to("res://Currencies and Shops/engineer shop/tool_shop_menu.tscn")
