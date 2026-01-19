extends Node

@export var gravity: float = 380.0
@export var fall_gravity: float = 520.0
@export var jump_velocity: float = -190.0
@export var double_jump_velocity: float = -205.0
@export var var_jump_multiplier: float = 0.5
@export var coyote_time: float = 0.1
@export var jump_buffer_time: float = 0.2
@export var max_jump_count: int = 1

@export var air_speed: float = 80
@export var air_acceleration: float = 50

@onready var parent = get_parent()


var jump_buffer: float = 0.0
var coyote_timer: float = 0.0


func _ready() -> void:
	parent.can_double_jump = false
	parent.is_falling = false
	#parent.jump_count = max_jump_count
	coyote_timer = 0.0
	jump_buffer = 0.0
	pass 


func _on_ground_state_state_physics_processing(delta: float) -> void:
		
	parent.is_falling = false
	#parent.jump_count = max_jump_count
	coyote_timer = coyote_time 
	parent.can_double_jump = true
	
	if Input.is_action_just_pressed("jump"):
		jump_buffer = jump_buffer_time
		
	if jump_buffer > 0.0:
		jump_buffer = 0.0
		coyote_timer = 0.0
		parent.velocity.y = jump_velocity
		parent.jump_count -= 1			
	
	#if Input.is_action_just_pressed("attack"):
		#parent.is_attacking = true
		#
	pass 


func _on_air_state_state_physics_processing(delta: float) -> void:
	
	if !parent.can_dash:
		return
		
	if Input.is_action_just_pressed("jump"):
		jump_buffer = jump_buffer_time		
	
	_gravity_and_jump_mechanic(delta)
	pass 
	
func _gravity_and_jump_mechanic(delta):

	var GRAVITY = gravity if parent.velocity.y < 0.0 else fall_gravity

	parent.velocity.y += GRAVITY * delta
	coyote_timer -= delta
	coyote_timer = clamp(coyote_timer, 0, coyote_time)
	
	jump_buffer -= delta
	jump_buffer =  clamp(jump_buffer, 0, jump_buffer_time)
	
	
	if jump_buffer > 0.0 and coyote_timer > 0.0:
		parent.velocity.y = jump_velocity
		coyote_timer = 0.0
		jump_buffer = 0.0
		parent.jump_count -= 1
		return
		
	if parent.can_double_jump and jump_buffer > 0.0:
		parent.velocity.y = double_jump_velocity
		parent.jump_count -= 1
		parent.can_double_jump = false		
		jump_buffer = 0.0
		print("2")
		
	if Input.is_action_just_released("jump") and parent.velocity.y < 0.0:
		parent.velocity.y *= var_jump_multiplier	
		print("3")	
		
	_air_movement(delta)			
	pass	
	
	
	
func _air_movement(delta):
	var direction = parent._set_direction()
	if direction.x != 0:
		parent.velocity.x = lerp(parent.velocity.x, air_speed * direction.x, air_acceleration * delta)	
	else:
		parent.velocity.x = lerp(parent.velocity.x, 0.0, air_acceleration * delta)		
	pass		
