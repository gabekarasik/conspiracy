class_name Player
extends Control

# Attributes every player will have
var team : String # Good or Evil
var role : String # Role in the game
var player_name : String # The name of the player
var current_night : int

var status : String # Alive or Dead

# Possible effects
var seduced : bool = false
var guarded : bool = false
var baptized : bool = false
var nights_to_die : Array = []

func _ready() -> void:
	var role_name = name
	role_name = role_name.replace('_', ' ').capitalize()
	role = role_name
	status = "Alive"
	
func wake_up(options, label, selector, button):
	return

func kill():
	if guarded:
		return false
	else:
		status = "Dead"
		return true
