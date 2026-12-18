extends Player

func wake_up(options, label, selector, button):
	if status == "Dead" or current_night == 1:
		return
	
	if seduced:
		guarded = true
		return self
		
	label.text = "Wake " + player_name + ", the Constable. Whom do they Guard?"
	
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
	choice.guarded = true
	label.text = choice.player_name + ", the " + choice.role + " has been Guarded."
	
	await button.pressed
	return(choice)
