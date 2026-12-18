extends Player

func wake_up(options, label, selector, button):
	if status == "Dead":
		return
	
	label.text = "Wake " + player_name + ", the " + role + ". Whom would you like to Seduce?"
	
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
	choice.seduced = true
	label.text = choice.player_name + ", the " + choice.role + " has been Seduced."
	
	await button.pressed
	return(choice)
