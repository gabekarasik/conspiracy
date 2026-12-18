extends Player

# Keeps track of the offset in case the Mad Scientist is Seduced
var night_offset : int = 0

# Player to be revived
var resurrection : Player = null

func wake_up(options, label, selector, button):
	if status == "Dead":
		return
		
	if (current_night - night_offset) % 4 == 0:
		if seduced:
			night_offset += 1
			return
	else:
		return
		
	label.text = "Wake " + player_name + ", the Mad Scientist. Whom do they Resurrect?"
	
	var i = 0
	for k in options:
		var player = options[k]
		if player.status == "Dead":
			selector.add_item(player.player_name + ", the " + player.role)
			selector.set_item_metadata(i, player)
			i += 1
	
	selector.show()
	await button.pressed
	selector.hide()
	
	var choice = selector.get_selected_metadata()
	resurrection = choice
	label.text = choice.player_name + ", the " + choice.role + ", has been Resurrected! They will return to Life at the end of this Night!"
	
	await button.pressed
	return
