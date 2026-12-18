extends Player

var master : Player

func wake_up(options, label, selector, button):
	if status == "Dead" or master.status == "Alive":
		return
		
	label.text = "Wake " + player_name + ", the Butler. Who will be their new Master?"
	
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
	master = choice
	label.text = choice.player_name + ", the " + choice.role + ", is " + player_name + "'s new Master."
				
	
	await button.pressed
	return
