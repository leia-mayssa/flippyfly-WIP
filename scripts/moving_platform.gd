extends AnimatableBody2D

@export var speed: float = 20.0
@export var margin: float = 10.0

@export var platform_half_width: float = 10.0

var direction: int = 1

func _physics_process(delta: float) -> void:
	var left_bound := global.MARGIN + platform_half_width
	var right_bound := 180 - global.MARGIN - platform_half_width
	
	global_position.x += direction * speed * delta
	
	if global_position.x <= left_bound:
		direction = 1
	elif global_position.x >= right_bound:
		direction = -1
