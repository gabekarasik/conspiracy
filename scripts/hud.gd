extends CanvasLayer

signal show_rules
signal play

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_rules_button_pressed() -> void:
	$TitleLabel.hide()
	$VBoxContainer.hide()


func _on_play_button_pressed() -> void:
	$TitleLabel.hide()
	$VBoxContainer.hide()
	play.emit()
