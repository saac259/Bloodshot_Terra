extends CanvasLayer

@export var in_game: bool = false

@onready var main_theme: Theme = preload("res://main_theme.tres")
@onready var options_popup: PopupPanel = get_node("OptionsPopup")
@onready var abandon_option: Button = get_node("CenterContainer/VBoxContainer/Abandon")

var fonts: Array = [preload("res://Art/my own art :thumbsup:/smart guy font.ttf"), preload("res://Art/my own art :thumbsup:/more legible font.ttf")]
var chosen_font: int = 0

func _ready() -> void:
	chosen_font = SaveFile.fetch_font_choice()
	main_theme.default_font = fonts[chosen_font]
	self.hide()
	if not in_game:
		abandon_option.hide()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		toggle_pause_menu()

func toggle_pause_menu() -> void:
	var new_state = !get_tree().paused
	if new_state:
		self.show()
	else:
		self.hide()
	get_tree().paused = new_state

func _on_unpause_pressed() -> void:
	toggle_pause_menu()
	
func _on_options_pressed() -> void:
	options_popup.popup_centered()
	
func _on_abandon_pressed() -> void:
	get_tree().paused = false
	SavedData.reset_data()
	SaveFile.set_first_try(false)
	SavedData.engineer_shop_mode = false
	SceneTransistor.start_transition_to("res://pre_game_area.tscn")
	
func _on_quit_pressed() -> void:
	get_tree().paused = false
	get_tree().quit()

func _on_default_pressed() -> void:
	chosen_font = 0

func _on_legible_pressed() -> void:
	chosen_font = 1
	
func _on_apply_pressed() -> void:
	main_theme.default_font = fonts[chosen_font]
	SaveFile.save_font_choice(chosen_font)

func _on_close_pressed() -> void:
	options_popup.hide()
