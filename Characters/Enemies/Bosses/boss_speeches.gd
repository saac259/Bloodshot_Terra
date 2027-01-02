extends Node

func boss_speech(chapter: int) -> void:
	get_tree().paused = true
	match chapter:
		1:
			await Game.text_box.display_text_array(["Activated: bool = true", "Directive: String = 'Protect blue'", "Help me..."])
		2:
			await Game.text_box.display_text_array(["Ah. The robot. I've heard about you.", "And you're here after my men, aren't you?", "Well, good thing I dismissed them all.", "Now my job is to make sure you can't follow."])
		3:
			await Game.text_box.display_text_array(["Oh. You're here.", "I'm certain you want to talk peace terms.", "Right after smashing through the entire Valley.", "This place has a mind of its own, you see.", "And I do not disagree with it."])
		4:
			await Game.text_box.display_text_array(["A new customer? Oh nevermind.", "You're that rampaging robot! How interesting.", "Well you've probably heard of me. Right? Right?!", "I'm The Auctioneer! Richest one in The Valley!", "And the poor ones here make such good workers...", "But! You've been scaring my customers!", "Wherever you go, they go no contact! Forever!", "I can't have you hurting business."])
		5:
			await Game.text_box.display_text_array(["You seem a formidible foe.", "Tearing through The Ruins, The Valley, our city itself.", "I wonder, where do you get the drive to fight so hard?", "Regardless, I will enjoy duelling you."])
		6:
			await Game.text_box.display_text_array(["Hello. I'm glad to finally meet you.", "I can tell that you're an honest soldier.", "Of course, you're misguided. You're misled.", "But you fight for what you think is right.", "That, I can respect.", "Perhaps if you were in charge of peace talks...", "...but they would never let you have that power.", "As such, I can only fight until death claims me."])
	get_tree().paused = false
