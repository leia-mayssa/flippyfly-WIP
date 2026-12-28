extends Camera2D

@export var player: CharacterBody2D

var highest_y: float

func _ready() -> void:
	highest_y = global_position.y - 120

func _process(delta: float) -> void:
	# smaller y, higher up
	if player.global_position.y < highest_y:
		highest_y = player.global_position.y
	global_position.y = highest_y + 120
