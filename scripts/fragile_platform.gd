extends StaticBody2D

func start_break_timer() -> void:
	$"../Timer".start()

func _on_timer_timeout() -> void:
	get_parent().queue_free()
