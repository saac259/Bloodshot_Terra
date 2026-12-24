extends Node2D

@onready var rich_text_label: RichTextLabel = get_node("AnimatedSprite2D/RichTextLabel")
@onready var animated_sprite: AnimatedSprite2D = get_node("AnimatedSprite2D")

@onready var click_area: Area2D = get_node("ClickArea")

@onready var yes_button: Button = get_node("AnimatedSprite2D/Yes")
@onready var no_button: Button = get_node("AnimatedSprite2D/No")

@export var characters_per_second: int = 12
@export var tutorial: bool = false

var answer: bool = false
var gave_answer: bool = false

var finished_typing: bool = false
var tween = null

var in_use: bool = false

signal _clicked_text_box
signal _gave_answer
signal finished_reading

var current_text: String = ""

var is_pressed = false

func _init() -> void:
	Game.text_box = self

func _ready() -> void:
	if tutorial:
		animated_sprite.play("tutorial")
	else:
		animated_sprite.play("crystal")
	self.hide()
	yes_button.hide()
	no_button.hide()

func display_text_array(text_array: Array) -> void:
	self.show()
	click_area.input_pickable = true
	in_use = true
	yes_button.hide()
	no_button.hide()
	for text in text_array:
		finished_typing = false
		current_text = text
		rich_text_label.text = current_text
		rich_text_label.visible_ratio = 0
		var total_characters = current_text.length()
		var duration = total_characters / characters_per_second
		tween = create_tween()
		tween.tween_property(rich_text_label, "visible_ratio", 1.0, duration)
		await tween.finished
		finished_typing = true
		await _clicked_text_box
	emit_signal("finished_reading")
	rich_text_label.text = ""
	self.hide()
	in_use = false
	click_area.input_pickable = false

func ask_question(text: String) -> bool:
	self.show()
	click_area.input_pickable = true
	in_use = true
	current_text = text
	rich_text_label.text = current_text
	rich_text_label.visible_ratio = 0
	var total_characters = current_text.length()
	var duration = total_characters / characters_per_second
	tween = create_tween()
	tween.tween_property(rich_text_label, "visible_ratio", 1.0, duration)
	await tween.finished
	yes_button.show()
	no_button.show()
	await _gave_answer
	rich_text_label.text = ""
	self.hide()
	in_use = false
	click_area.input_pickable = false
	return answer

func _on_yes_pressed() -> void:
	answer = true
	emit_signal("_gave_answer")

func _on_no_pressed() -> void:
	answer = false
	emit_signal("_gave_answer")

func _on_click_area_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	print("i got inputted")
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				is_pressed = true
				print("i got clicked with left mouse button")
			elif is_pressed:
				is_pressed = false
				if not finished_typing:
					if tween and tween.is_valid():
						tween.custom_step(INF)
						return
				emit_signal("_clicked_text_box")

func _on_click_area_mouse_exited() -> void:
	is_pressed = false
