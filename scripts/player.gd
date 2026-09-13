extends CharacterBody2D

@export var gravity: float = 800.0
@export var side_speed: float = 150.0
@export var max_fall_speed: float = 400.0

@export var player_half_width: float = 10.0

# normal bounce
@export var n_height: float = 100.0
@export var n_time_up: float = 0.25
var n_vel: float # vel
var n_acc: float # acc

# high bounce
@export var h_height: float = 200.0
@export var h_time_up: float = 0.25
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
	
	move_and_slide()
	#print("velocity: ", velocity, " position: ", position)
	
	# wrapping behaviour
	if global_position.x < -player_half_width:
		global_position.x = 180 + player_half_width
	elif global_position.x > 180 + player_half_width:
		global_position.x = -player_half_width

func _on_area_2d_body_entered(body: Node2D) -> void:
	if velocity.y < 0:
		return
		
	# basic, fragile and moving platform
	if body.is_in_group("normal_bounce"):
		velocity.y = n_vel
		curr_acc = n_acc
		if body.is_in_group("fragile"):
			print("fragile!")
			body.start_break_timer()
	# spring platform
	elif body.is_in_group("high_bounce"):
		velocity.y = h_vel
		curr_acc = h_acc
	# spikes platform
	elif body.is_in_group("kill"):
		is_dead = true
