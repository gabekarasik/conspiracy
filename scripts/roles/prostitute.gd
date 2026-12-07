extends Player

func wake_up(options, label, selector, button):
	label.text = "Wake " + player_name + ", the " + role + ". Whom would you like to Seduce?"
	
	for i in range(options.size()):
		var player = options[i]
		selector.add_item(player.player_name)
		selector.set_item_metadata(i, player)
	
	selector.show()
	await button.pressed
	selector.hide()
	
	var choice = selector.get_selected_metadata()
	choice.seduced = true
	label.text = choice.player_name + ", the " + choice.role + " has been seduced."
	
	await button.pressed
