extends Control

var player : Player

func _ready() -> void:
	pass

func create(p):
	player = p
	$Label.text = player.role



func _on_button_pressed() -> void:
	player.player_name = $HBoxContainer/LineEdit.text
	queue_free()
	print(player.role + ': ' + player.player_name)
