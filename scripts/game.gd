extends Node2D

# Tracking players
var players : Dictionary
var living : Array
var dead : Array
var night_powers : Array = []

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
		
		players[child.role] = child
		living.append(child)
	
	players["Dame"].butler = players["Butler"]
	players["Butler"].master = players["Dame"]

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
	for player in night_powers:
		await player.test_wake(living, $Night/VBoxContainer/Label, $Night/VBoxContainer/OptionButton, $Night/VBoxContainer/Button)
			
	
func run_day():
	pass
