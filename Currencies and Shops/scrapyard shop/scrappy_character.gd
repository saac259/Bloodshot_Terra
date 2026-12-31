extends Node2D

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")

var selling_item: int = 0
var bought_out: bool = false

func _ready() -> void:
	animation_player.play("idle")
	selling_item = randi() % 4
	#selling_item = 2


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if not bought_out:
				match selling_item:
					0:
						await sell_fuel()
					1:
						await sell_animas()
					2:
						await sell_crossbow()
					3:
						await sell_grenade_launcher()
			else:
				Game.text_box.display_text_array(["I don't have anything else to sell you.", "Next time we meet, I'll probably be restocked."])


func sell_fuel() -> void:
	await Game.text_box.display_text_array(["Hey! You! Come over here!", "I have some fuel for sale, for a great price too!", "20 Opuls for some fuel, how 'bout that?"])
	await Game.text_box.ask_question("Purchase the fuel?")
	var answer = Game.text_box.answer
	if answer and SavedData.per_run_currency >= 20:
		bought_out = true
		Game.player.steal_health(5)
		SavedData.per_run_currency -= 20
	else:
		Game.text_box.display_text_array(["Please? I really need the money.", "Without good sales, I won't make rent! I'll starve!"])

func sell_animas() -> void:
	await Game.text_box.display_text_array(["Hey! You! Come over here!", "I have some gems for sale, I dunno why they glow...", "50 Opuls for all 10 of them, how 'bout that?"])
	await Game.text_box.ask_question("Purchase the gems?")
	var answer = Game.text_box.answer
	if answer and SavedData.per_run_currency >= 50:
		bought_out = true
		SavedData.per_save_currency += 10
		SavedData.per_run_currency -= 50
	else:
		Game.text_box.display_text_array(["Please? I really need the money.", "The boss has me scavenging every day, I need this!"])

func sell_crossbow() -> void:
	await Game.text_box.display_text_array(["Hey! You! Come over here!", "I have a tool for sale, it can stun anything!", "100 Opuls for it, how 'bout that?"])
	await Game.text_box.ask_question("Purchase the crossbow?")
	var answer = Game.text_box.answer
	if answer and SavedData.per_run_currency >= 100:
		bought_out = true
		var weapon = load("res://Weapons/crossbow.tscn").instantiate()
		weapon.on_floor = true
		get_tree().current_scene.add_child(weapon)
		weapon.global_position = self.global_position + Vector2.DOWN * 16
		SavedData.per_run_currency -= 100
	else:
		Game.text_box.display_text_array(["Please? I really need the money.", "I just need food on the table..."])

func sell_grenade_launcher() -> void:
	await Game.text_box.display_text_array(["Hey! You! Come over here!", "I have a tool for sale, it can slow enemies!", "70 Opuls for it, how 'bout that?"])
	await Game.text_box.ask_question("Purchase the smoke grenade launcher?")
	var answer = Game.text_box.answer
	if answer and SavedData.per_run_currency >= 70:
		bought_out = true
		var weapon = load("res://Weapons/smoke_grenade.tscn").instantiate()
		weapon.on_floor = true
		get_tree().current_scene.add_child(weapon)
		weapon.global_position = self.global_position + Vector2.DOWN * 16
		SavedData.per_run_currency -= 70
	else:
		Game.text_box.display_text_array(["Please? I really need the money.", "Anything for my next meal..."])
