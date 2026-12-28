extends Node2D

@export var player: CharacterBody2D
@export var camera: Camera2D
@export var platform_scenes: Array[PackedScene]
@export var spacing: float = 50.0

var is_active: bool = false
var last_platform_y: float = 0.0

func _ready() -> void:
	last_platform_y = 0.0
	
func _process(delta: float) -> void:
	if not is_active:
		return
	
	# if the player has climbed close enough to the last platform, spawn another
	if player.global_position.y < last_platform_y + 200:
		spawn_platform()
		
	# despawn platforms when out of camera
	for platform in get_children():
		if platform.global_position.y > camera.global_position.y + (global.SCREEN_HEIGHT / 2.0):
			platform.queue_free()

func start() -> void:
	if is_active:
		return
	is_active = true
	spawn_platform()

func spawn_platform() -> void:
	var chosen_platform = platform_scenes[randi() % platform_scenes.size()]
	var new_platform = chosen_platform.instantiate()
	
	var platform_half_width = 10.0
	var x_pos = randf_range(global.MARGIN + platform_half_width, global.SCREEN_WIDTH - global.MARGIN - platform_half_width)
	
	last_platform_y -= spacing
	new_platform.position = Vector2(x_pos, last_platform_y)
	
	add_child(new_platform)
	
func stop() -> void:
	is_active = false
