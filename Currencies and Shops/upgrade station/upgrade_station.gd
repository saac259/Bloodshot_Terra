extends CharacterBody2D

@onready var animation_player: AnimationPlayer = get_node("AnimationPlayer")
@onready var player_move_marker: Marker2D = get_node("PlayerMoveMarker")

var player_inside: bool = false

func _on_click_area_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed and player_inside:
			play_upgrade_cutscene()

func _on_nearby_area_body_entered(body: Node2D) -> void:
	if body == Game.player:
		player_inside = true


func _on_nearby_area_body_exited(body: Node2D) -> void:
	if body == Game.player:
		player_inside = false

func play_upgrade_cutscene() -> void:
	move_player_to_marker()
	animation_player.play("initialise upgrade station")
	
func move_player_to_marker() -> void:
	var tween = create_tween()
	tween.tween_property(Game.player, "position", player_move_marker.position, 0.5)
