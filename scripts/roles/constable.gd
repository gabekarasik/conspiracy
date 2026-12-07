extends Player

func wake_up(options, label, selector, button):
	label.text = "Wake " + player_name + ", the " + role + ". Whom do they Guard?"
	await button.pressed
