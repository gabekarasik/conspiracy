extends Node2D

# Tracking players
var players : Dictionary
var night_powers : Array = []
var marked_for_death : Array = []

# Tracking win conditions
var living_good : int = 0
var living_evil : int = 0

# Tracking night/day cycle
var night : int = 1
var day : int = 1

const EVIL_TEAM = ['Assassin', "Baron", "Prostitute", "Spy"]

@export var assign : PackedScene

func _ready() -> void:
	$Scroller.hide()
	$Continue.hide()
	$Night.hide()
	populate_players()
	populate_powers_array()
	
func populate_players():
	var roles = $Roles
	for child in roles.get_children():
		if child.role in EVIL_TEAM:
			child.team = "Evil"
			living_evil += 1
		else:
			child.team = "Good"
			living_good += 1
		
		child.current_night = night
		players[child.role] = child
	
	players["Butler"].master = players["Dame"]
	players["Baron"].assassin = players["Assassin"]

func populate_powers_array():
	night_powers.append(players["Prostitute"])
	night_powers.append(players["Constable"])
	night_powers.append(players["Assassin"])
	night_powers.append(players["Baron"])
	night_powers.append(players["Fortune Teller"])
	night_powers.append(players["Detective"])
	night_powers.append(players["Spy"])
	night_powers.append(players["Huntsman"])
	night_powers.append(players["Mad Scientist"])
	night_powers.append(players["Butler"])

func _on_hud_play() -> void:
	for role in players:
		var player_assign = assign.instantiate()
		player_assign.create(players[role])
		
		$Scroller/ScrollContainer/VBoxContainer/VBoxContainer2.add_child(player_assign)
	
	$Scroller.show()

func _on_scroller_start_game() -> void:
	$Scroller.hide()
	night1()
	
func night1():
	$Night1.show()
	$Continue.show()
	var night_label = $Night1/Label
	night_label.text = "Give %s, the Constable, their hat." % players["Constable"].player_name
	await $Continue.pressed
	night_label.text = "Wake %s, the Butler, and show them their Master, %s, the Dame" % [players["Butler"].player_name, players["Dame"].player_name]
	await $Continue.pressed
	night_label.text = "Wake %s, the Prostitute, and show them %s, the Baron" % [players["Prostitute"].player_name, players["Baron"].player_name]
	await $Continue.pressed
	run_night()
	
func run_night():
	$Night1.hide()
	$Continue.hide()
	$Night.show()
	
	var reset : Array = []
	
	for player in night_powers:
		var affected = await player.wake_up(players, $Night/VBoxContainer/Label, $Night/VBoxContainer/OptionButton, $Night/VBoxContainer/Button)
		if affected:
			if affected.nights_to_die.size() > 0 and !(affected in marked_for_death):
				marked_for_death.append(affected)
			reset.append(affected)
		$Night/VBoxContainer/OptionButton.clear()
	
	var announcements : Dictionary = {
		"Guarded" : null,
		"Deaths" : [],
		"Resurrected" : null
	}
	
	var unmark : Array = []
	for player in marked_for_death:
		for num in player.nights_to_die:
			if num == night:
				if player.kill():
					if player.team == "Good":
						living_good -= 1
					else:
						living_evil -= 1
					unmark.append(player)
					announcements["Deaths"].append(player.player_name)
				else:
					player.nights_to_die.erase(night)
					if player.nights_to_die.size() == 0:
						unmark.append(player)
	for player in unmark:
		marked_for_death.erase(player)
		
	for player in reset:
		if player.guarded:
			announcements["Guarded"] = player.player_name
		player.seduced = false
		player.guarded = false
	
	var mad_scientist = players["Mad Scientist"]
	var ghost = mad_scientist.resurrection
	if ghost:
		ghost.status = "Alive"
		announcements["Resurrected"] = ghost.player_name
		mad_scientist.resurrection = null
	
	await show_announcements(announcements, $Night/VBoxContainer/Label, $Night/VBoxContainer/Button)
	
	run_day()
	
func show_announcements(announcements : Dictionary, label, button):
	label.text = "Wake everyone, it's morning! Time to announce the Night's acctivities."
	await button.pressed
	
	label.text = announcements["Guarded"] + " was Guarded by the Constable."
	await button.pressed
	
	var deaths = announcements["Deaths"]
	if deaths.size == 1:
		label.text = deaths[0] + " has Died!"
		await button.pressed
	elif deaths.size > 1:
		var names = ""
		for i in range(deaths.size()):
			if i == 0:
				names += deaths[i]
			elif i == deaths.size() - 1:
				names += ", and " + deaths[i]
			else:
				names += ", " + deaths[i]
		label.text = names + " have died!"
		await button.pressed
		
	if announcements["Resurrected"]:
		label.text = announcements["Resurrected"] + " has been brought back to life!"
		await button.pressed
		
func run_day():
	pass
