extends CharacterBody2D

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")
@onready var player_move_marker: Marker2D = get_node("PlayerMoveMarker")

var player_inside: bool = false

func _on_click_area_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed and player_inside and SavedData.engineer_shop_mode:
			print(SavedData.current_chapter)
			print(SavedData.times_upgraded)
			print(SavedData.boss_crystal)
			if SavedData.current_chapter != 1 and SavedData.times_upgraded == SavedData.current_chapter - 2 and SavedData.boss_crystal >= 1:
				play_upgrade_cutscene()

func _on_nearby_area_body_entered(body: Node2D) -> void:
	if body == Game.player:
		player_inside = true


func _on_nearby_area_body_exited(body: Node2D) -> void:
	if body == Game.player:
		player_inside = false

func play_upgrade_cutscene() -> void:
	await move_player_to_marker()
	Game.player.hide()
	animation_player.play("initialise_upgrade_station")
	await animation_player.animation_finished
	animation_player.play("crystal_break")
	await animation_player.animation_finished
	SceneTransistor.start_transition_to("res://Currencies and Shops/engineer shop/boss_crystal_upgrade_menu.tscn")
	
func move_player_to_marker() -> void:
	Game.player.movement_allowed = false
	Game.player.collision_shape.disabled = true
	Game.player.mov_direction = Vector2.ZERO
	Game.player.velocity = Vector2.ZERO
	var tween = create_tween()
	tween.tween_property(Game.player, "global_position", player_move_marker.global_position, 0.5)
	await tween.finished
