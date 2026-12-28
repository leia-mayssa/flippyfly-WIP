extends CanvasLayer

signal restart_requested

var restart_has_been_requested: bool = false

func _input(event: InputEvent) -> void:
	if restart_has_been_requested:
		return
	
	if event.is_action("start_game"):
		restart_has_been_requested = true
		restart_requested.emit()
