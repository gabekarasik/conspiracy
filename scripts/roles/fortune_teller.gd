extends Player

func wake_up(options, label, selector, button):
	if status == "Dead" or seduced:
		return
		
	label.text = "Wake " + player_name + ", the Fortune Teller. Whose fate do they Divine?"
	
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
	if choice.night_to_die == current_night + 1:
		label.text = choice.player_name + ", the " + choice.role + " is in danger!"
	else:
		label.text = choice.player_name + ", the " + choice.role + " is safe... for now!"
	
	await button.pressed
	return
