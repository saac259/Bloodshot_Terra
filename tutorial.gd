extends Node2D

@onready var tutorial_room: Node2D = get_node("TutorialRoom")
@onready var tutorial_timer: Timer = get_node("TutorialTimer")
@onready var text_box: Node2D = get_node("UI/NewTextBox")

var tutorial_step: int = 0
var experienced_death: bool = false

func _ready() -> void:
	SavedData.doing_tutorial = true
	Game.player.in_game = false
	Game.player.invincible = true
	Game.player.movement_allowed = false
	Game.player.attack_allowed = false
	Game.player.abilities_allowed = false
	tutorial_step = SavedData.tutorial_step
	dialogue_and_modifiers()
	
func dialogue_and_modifiers() -> void:
	tutorial_step += 1
	match tutorial_step:
		1:
			await text_box.display_text_array(["Hello and welcome to the HyperIntelligent Robot Training Course!", "This textbox system was highly inspired by Hollow Knight / Silksong.", "The text printing animation can be skipped by clicking the textbox.", "Here, you will learn about the inhabitants of our world.", "Some of these inhabitants are dangerous and must be exterminated.", "Firstly, start moving around!", "Use WASD to move and navigate yourself to the next room via that door."])
			Game.player.movement_allowed = true
			tutorial_room._open_doors()
		2:
			await text_box.display_text_array(["Your arm carries a blade, which is a great weapon.", "Practice swinging it by clicking your left mouse button.", "The weapon also has a charge attack.", "Hold down left click until the weapon is fully charged, then release.", "Practice your attack and charge attack until you are satisfied.", "Then, come through the door for the next lesson."])
			Game.player.movement_allowed = true
			Game.player.attack_allowed = true
			tutorial_room._open_doors()
		
		3:
			await text_box.display_text_array(["The reason you are armed is simple. We have enemies.", "These enemies range from wild animals to creatures similar to us.", "No matter what, do not forget that all enemies are dangerous.", "Some may appear passive and docile, but do not be deceived.", "Strike them down first, before they strike you down.", "In this simulation you cannot be harmed, but practice dodging anyways.", "Some simulated enemies will now be spawned."])
			Game.player.movement_allowed = true
			Game.player.attack_allowed = true
			tutorial_room.tutorial_spawn_enemy(tutorial_room.ENEMY_SCENES.CRAWLER)
			tutorial_room.tutorial_spawn_enemy(tutorial_room.ENEMY_SCENES.FLYING_CREATURE)
			tutorial_room.tutorial_spawn_enemy(tutorial_room.ENEMY_SCENES.GOBLIN)
		4:
			await text_box.display_text_array(["As you have likely noticed, the top left of your screen has your fuel bars.", "When it is red, you move faster at the cost of it also draining faster.", "Your fuel will slowly run down until you hit an enemy to regain it.", "You have many powerful abilities, but they will all cost you precious fuel.", "Press shift to transform into a swimming form, where you move quickly.", "In this form you cannot take damage from enemies but cannot deal damage to them.", "Also, you can hold E to sacrifice a major amount of health for an explosion.", "When you have finished trying your new abilities, continue onwards."])
			Game.player.movement_allowed = true
			Game.player.attack_allowed = true
			Game.player.abilities_allowed = true
			tutorial_room._open_doors()
		5:
			await text_box.display_text_array(["Your most useful ability is the grapple. The right mouse button triggers it.", "It costs a moderate amount of fuel and pulls you to a selected enemy.", "Upon contact, you will deal great damage while staying invulnerable yourself.", "Try it out on this enemy."])
			Game.player.movement_allowed = true
			Game.player.attack_allowed = true
			Game.player.abilities_allowed = true
			tutorial_room.tutorial_spawn_enemy(tutorial_room.ENEMY_SCENES.FLYING_CREATURE)
		6:
			await text_box.display_text_array(["On your journeys, you may encounter new tools and weapons.", "You can scroll with the mouse wheel to swap between weapon and tool.", "You can also drop them by pressing Q.", "We can also produce those tools, but at quite a steep cost.", "One of our tools is the Crossbow. It fires a sleep dart that stuns enemies.", "You can buy these tools with currency you gain on your journeys."])
			Game.player.movement_allowed = true
			Game.player.attack_allowed = true
			tutorial_room._spawn_weapon()
			tutorial_room._open_doors()
		7:
			await text_box.display_text_array(["Out there, you can find traps, treasures and fuel.", "Traps are set by the enemy. Do your best to avoid them.", "Rarely you can find free stashes of Opuls, the common currency.", "Defeating enemies will give Opuls and Animas, the rarer currency.", "We trade using Animas, neutral parties may take Opuls.", "If you are lucky, you may find free stashes of fuel too."])
			Game.player.movement_allowed = true
			tutorial_room.activate_traps_and_heals()
			tutorial_room._open_doors()
		8:
			await text_box.display_text_array(["We will send you on 6 missions, at the end of each there are powerful enemies.", "We call these enemies 'boss enemies'. They are extremely dangerous.", "Defeating them clears the way for us. You can then move to the next mission.", "We cannot yet simulate these boss enemies due to a lack of data."])
			Game.player.movement_allowed = true
			tutorial_room._open_doors()
		9:
			await text_box.display_text_array(["Unfortunately, all these enemies can and will try to take you down.", "In the event that you are downed, we will bring you back to safety.", "You will be repaired at the closest safe zone and then sent back.", "Mark cleared rooms midway through your journey with Safety Beacons.", "Those will also be purchasable with Animas."])
			Game.player.movement_allowed = true
			tutorial_room._open_doors()
		10:
			await text_box.display_text_array(["There is little now to do but implement you into your true body.", "We expect a lot from you, soldier, do not let us down."])
			Game.player.movement_allowed = true
			SavedData.just_finished_tutorial = true
			SaveFile.mark_tutorial_completed()
			tutorial_room._open_doors()
