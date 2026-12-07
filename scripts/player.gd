class_name Player
extends Control

# Attributes every player will have
var team : String # Good or Evil
var role : String # Role in the game
var player_name : String # The name of the player

var status : String # Alive or Dead

# Possible effects
var seduced : bool = false
var guarded : bool = false
var baptized : bool = false

# Any player could have a Butler
var butler : Player = null

func _ready() -> void:
	var role_name = name
	role_name = role_name.replace('_', ' ').capitalize()
	role = role_name
	
func test_wake(options, label, selector, button):
	if status == "Dead":
		return
	
	if role != "Butler" and seduced:
		return
		
	await wake_up(options, label, selector, button)
	
func wake_up(options, label, selector, button):
	return
