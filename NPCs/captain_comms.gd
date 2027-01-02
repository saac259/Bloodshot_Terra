extends Node

func get_comms_start(chapter: int) -> void:
	get_tree().paused = true
	match chapter:
		1:
			await Game.text_box.display_text_array(["Hello, robot. This is your captain speaking.", "This is an area known as The Ruins.", "Your mission is to destroy a group of wild robots.", "Ironic, huh? Some part of me hopes that you fail."])
		2:
			await Game.text_box.display_text_array(["Hello. This is your captain speaking.", "This mission continues your work in The Ruins.", "Your goal is to hunt down a captain of the red tribe.", "He and his squad have been spying on our operations.", "We cannot allow the red tribe any information."])
		3:
			await Game.text_box.display_text_array(["Hello. This is your captain speaking.", "You are headed into The Valley, an uncharted area for us.", "Your goal is to clear the way for our soldiers to follow.", "The Valley is inhabited by members of the green tribe.", "They have been neutral in our conflict so far.", "If you are able, negotiate with their leader."])
		4:
			await Game.text_box.display_text_array(["Hello. This is your captain speaking.", "This mission continues your work in The Valley.", "Your goal is to clear out a blockade there.", "A salesman there owns immense wealth and has many followers.", "These followers have blocked our soldiers from advancing.", "Get the blockade lifted by any means necessary."])
		5:
			await Game.text_box.display_text_array(["Hey, this is your captain speaking.", "You're headed into The City, built by the red tribe.", "Their army and their king are based here, be careful.", "Your goal is to get in and get the gates open.", "Watch out for their army's general.", "She's the strongest one in the red tribe."])
		6:
			await Game.text_box.display_text_array(["Hey, this is your captain speaking.", "This final mission continues your work in The City.", "The city is clear but the royal palace is still protected.", "It is shielded by a powerful crystal barrier.", "Your goal is to destroy it to let our soldiers in.", "We don't know who maintains the barrier, so find out.", "Good luck, soldier. I believe in you."])
	get_tree().paused = false

func get_comms_boss(chapter: int) -> void:
	get_tree().paused = true
	match chapter:
		1:
			await Game.text_box.display_text_array(["Hello, robot. This is your captain speaking.", "You're pretty close to the Rogue Robots now.", "I would say good luck, but...", "...I don't think you deserve it."])
		2:
			await Game.text_box.display_text_array(["Hello. This is your captain speaking.", "You're very close to the Red Captain now.", "There may be some hope for you if you take him down."])
		3:
			await Game.text_box.display_text_array(["Hello. This is your captain speaking.", "Apparently you're very close to the Green Tribe Leader", "Try negotiating if possible, but be prepared.", "He might not be in the mood for talking."])
		4:
			await Game.text_box.display_text_array(["Hello. This is your captain speaking.", "The rich guy with the followers is very close.", "I've just been told he calls himself The Auctioneer.", "Force him and his followers out of our way."])
		5:
			await Game.text_box.display_text_array(["Hey, this is your captain speaking.", "You're dangerously close to the Red General.", "Maintain vigilance. Keep yourself safe."])
		6:
			await Game.text_box.display_text_array(["Hey, this is your captain speaking.", "You're near the source of the barrier.", "I'm being told it may be the Red King himself.", "Whoever it is, get that barrier down.", "Again, I believe in you. Make us proud."])
	get_tree().paused = false
