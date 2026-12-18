extends Player

var assassin : Player

func wake_up(options, label, selector, button):
	if assassin.status == "Alive":
		return
		
	if status == "Dead" or seduced:
		return
		
	label.text = "Wake " + player_name + ", the Baron. Whom do they Conspire to Murder?"
	
	var i = 0
	for k in options:
		var player = options[k]
		if player.status == "Alive":
			selector.add_item(player.player_name + ", the " + player.role)
			selector.set_item_metadata(i, player)
			i += 1
	
	selector.show()
	await button.pressed
	selector.hide()
	
	var choice = selector.get_selected_metadata()
	choice.nights_to_die.append(current_night + 1)
	label.text = choice.player_name + ", the " + choice.role + " has been Marked for Death."
	
	await button.pressed
	return(choice)
	
