extends Node2D

@onready var player = $Player
@onready var spawner = $Spawner

var game_started: bool = false

func _ready() -> void:
	pass
	
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("start_game"):
		start_game()

func start_game() -> void:
	if game_started:
		return
	game_started = true
	spawner.start()
	player.launch()
