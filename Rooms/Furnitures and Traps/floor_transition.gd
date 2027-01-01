extends Area2D

@onready var scene_timer: Timer = get_node("SceneTimer")
@onready var collision_shape: CollisionShape2D = get_node("CollisionShape2D")
@onready var player_move_marker: Marker2D = get_node("PlayerMoveMarker")

func _on_body_entered(_body: Node2D) -> void:
	print("player entered")
	collision_shape.set_deferred("disabled", true)
	scene_timer.start()
	await move_player_to_marker()

func move_player_to_marker() -> void:
	Game.player.switch_camera()
	Game.player.movement_allowed = false
	Game.player.collision_shape.disabled = true
	Game.player.mov_direction = Vector2.ZERO
	Game.player.velocity = Vector2.ZERO
	var tween = create_tween()
	tween.tween_property(Game.player, "global_position", player_move_marker.global_position, 1)
	await tween.finished

func _on_scene_timer_timeout() -> void:
	if SavedData.num_floor == SavedData.max_floors:
		SavedData.boss_crystal = 1
		SaveFile.save_currency()
		SavedData.reset_data()
		SaveFile.unsave_safe_area()
		SaveFile.save_chapter_completion(SavedData.current_chapter)
		SavedData.engineer_shop_mode = false
		SaveFile.set_first_try(true)
		SceneTransistor.start_transition_to("res://pre_game_area.tscn")
	else:
		SceneTransistor.start_transition_to("res://game.tscn")
