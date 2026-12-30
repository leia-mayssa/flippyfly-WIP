extends CharacterBody2D

const LOOK_LEFT_TEXTURE = preload("res://assets/flippy_look_left.png")
const LOOK_RIGHT_TEXTURE = preload("res://assets/flippy_look_right.png")

@onready var sprite: Sprite2D = $Sprite2D

@export var gravity: float = 400.0
@export var side_speed: float = 150.0
@export var max_fall_speed: float = 300.0

@export var player_half_width: float = 16.0

# normal bounce
@export var n_height: float = 200.0
@export var n_time_up: float = 0.50
var n_vel: float # vel
var n_acc: float # acc

# high bounce
@export var h_height: float = 800.0
@export var h_time_up: float = 1.0

var h_vel: float # vel
var h_acc: float # acc

var curr_acc: float

var is_dead: bool = false


func _get_vel(height: float, time_up: float) -> float:
	# return initial velocity given height and time_up
	return -(2.0 * height) / time_up

func _get_acc(height: float, time_up: float) -> float:
	# return acceleration given height and time_up
	return (2.0 * height) / (time_up * time_up)

func _ready() -> void:
	# normal bounce
	n_vel = _get_vel(n_height, n_time_up)
	n_acc = _get_acc(n_height, n_time_up)
	
	# high bounce
	h_vel = _get_vel(h_height, h_time_up)
	h_acc = _get_acc(h_height, h_time_up)

func _physics_process(delta: float) -> void:
	if is_dead:
		return
	
	if velocity.y >= 0: # accelerates downward due to gravity
		velocity.y += gravity * delta
	else: # during bounce/moving up
		velocity.y += curr_acc * delta
	velocity.y = min(velocity.y, max_fall_speed)
	
	# left/right movement
	var direction := Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * side_speed
	
	# eye movement depending on direction
	if direction < 0:
		sprite.texture = LOOK_LEFT_TEXTURE
	elif direction > 0:
		sprite.texture = LOOK_RIGHT_TEXTURE
	
	move_and_slide()
	
	if velocity.y >= 0:
		_check_for_bounce()
	
	# wrapping behaviour
	if global_position.x < -player_half_width:
		global_position.x = global.SCREEN_WIDTH + player_half_width
	elif global_position.x > global.SCREEN_WIDTH + player_half_width:
		global_position.x = -player_half_width

func _check_for_bounce() -> void:
	for body in $Area2D.get_overlapping_bodies():
		# spikes platform
		if body.is_in_group("kill"):
			die()
			return
		# basic, fragile and moving platform
		elif body.is_in_group("normal_bounce"):
			_apply_bounce(n_vel, n_acc)
			if body.is_in_group("fragile"):
				print("fragile!")
				body.start_break_timer()
			return
		# spring platform
		elif body.is_in_group("high_bounce"):
			_apply_bounce(h_vel, h_acc)
			return

func _apply_bounce(vel: float, acc: float) -> void:
	velocity.y = vel
	curr_acc = acc
	
func launch() -> void:
	_apply_bounce(h_vel, h_acc)
	
func die() -> void:
	is_dead = true
	velocity = Vector2.ZERO
