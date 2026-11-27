extends Node2D

var players : Dictionary
var unpaired_dames : Array
var unpaired_butlers : Array

const EVIL_TEAM = ['Assassin', "Baron", "Prostitute", "Spy"]

func _ready() -> void:
	create_roles()
	

func create_roles():
	var dir = DirAccess.open("res://scripts/roles")
	if dir:
		dir.list_dir_begin()
		var file = dir.get_next()
		while file != "":
			var script = load(dir.get_current_dir().path_join(file))
			var new_player = script.new()
			if new_player.role in EVIL_TEAM:
				new_player.team = "Evil"
			else:
				new_player.team = "Good"
			
			file = dir.get_next()
			file = dir.get_next()
