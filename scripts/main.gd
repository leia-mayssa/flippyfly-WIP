extends Node2D

const GAME_OVER_SCENE = preload("res://scenes/game_over.tscn")
const DEATH_MARGIN: float = 32.0

@onready var player = $Player
@onready var spawner = $Spawner
@onready var camera = $Camera2D

var game_started: bool = false
var game_is_over: bool = false

# score is camera's displacement
var score: int
var offset: float
	
func _process(_delta: float) -> void:
	if not game_started:
		if Input.is_action_just_pressed("start_game"):
			start_game()
		return
	
	if game_is_over:
		return
	
	score = int((offset - camera.global_position.y) / 10.0)
	
	# player hits spike
	if player.is_dead:
		game_over()
		return
		
	# player falls off-screen
	var bottom_of_screen: float = camera.global_position.y + (get_viewport_rect().size.y / 2.0)
	if player.global_position.y > bottom_of_screen + DEATH_MARGIN:
		game_over()

func start_game() -> void:
	if game_started:
		return
	game_started = true
	spawner.start()
	player.launch()
	
	score = 0
	offset = camera.global_position.y
	
func game_over() -> void:
	game_is_over = true
	player.die()
	spawner.stop()
	print(score)
	
	var game_over_screen = GAME_OVER_SCENE.instantiate()
	add_child(game_over_screen)
	
	game_over_screen.restart_requested.connect(restart_game)
	
func restart_game() -> void:
	get_tree().reload_current_scene()
