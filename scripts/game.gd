extends Node2D

var players : Dictionary
var unpaired_dames : Array
var unpaired_butlers : Array

const EVIL_TEAM = ['Assassin', "Baron", "Prostitute", "Spy"]

@export var assign : PackedScene

func _ready() -> void:
	$Scroller.hide()
	populate_players()
	
func populate_players():
	var roles = $Roles
	for child in roles.get_children():
		if child.role in EVIL_TEAM:
			child.team = "Evil"
		else:
			child.team = "Good"
		
		players[child.role] = child


func _on_hud_play() -> void:
	for role in players:
		var player_assign = assign.instantiate()
		player_assign.create(players[role])
		
		$Scroller/ScrollContainer/VBoxContainer.add_child(player_assign)
	
	$Scroller.show()
