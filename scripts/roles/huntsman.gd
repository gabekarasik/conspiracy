extends Player

var power_used : bool = false

func wake_up(options, label, selector, button):
	if status == "Dead" or seduced or power_used or current_night == 1:
		return
		
	label.text = "Wake " + player_name + ", the Huntsman. Who is their Quarry?"
	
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
	power_used = true
	if !(current_night in choice.nights_to_die):
		choice.nights_to_die.append(current_night)
	label.text = choice.player_name + ", the " + choice.role + ", has been Hunted. They will die at the end of this Night."
	
	await button.pressed
	return(choice)
