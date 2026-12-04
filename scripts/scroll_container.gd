extends CanvasLayer

signal start_game



func _on_continue_pressed() -> void:
	start_game.emit()
