extends Player

var uncovered_evil : Array = []

func wake_up(options, label, selector, button):
	if status == "Dead" or seduced:
		return
		
	label.text = "Wake " + player_name + ", the Detective. Whom do they Investigate?"
	
	var i = 0
	for k in options:
		var player = options[k]
		selector.add_item(player.player_name + ", the " + player.role)
		selector.set_item_metadata(i, player)
		i += 1
	
	selector.show()
	await button.pressed
	selector.hide()
	
	var choice = selector.get_selected_metadata()
	if choice.team == "Good":
		label.text = choice.player_name + " is Good!"
	else:
		if ! (choice in uncovered_evil):
			if uncovered_evil.size() >= 2:
				label.text = choice.player_name + " is the " + choice.role
			else:
				label.text = choice.player_name + " is Evil!"
			
			uncovered_evil.append(choice)
		else:
			label.text = choice.player_name + " is Evil!"
				
	
	await button.pressed
	return
