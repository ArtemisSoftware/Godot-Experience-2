extends Node

@export var gravity: float = 380.0
@export var fall_gravity: float = 520.0
@export var jump_velocity: float = -190.0
@export var double_jump_velocity: float = -205.0
@export var var_jump_multiplier: float = 0.5
@export var coyote_time: float = 0.3
@export var max_jump_count: int = 3

@export var air_speed: float = 80
@export var air_acceleration: float = 50

@onready var parent = get_parent()


var coyote_timer: float


func _ready() -> void:
	parent.is_falling = false
	parent.jump_count = max_jump_count
	coyote_timer = coyote_time
	pass 


func _on_ground_state_state_physics_processing(delta: float) -> void:
		
	parent.is_falling = false
	parent.jump_count = max_jump_count
	coyote_timer = coyote_time 
	
	if Input.is_action_just_pressed("attack"):
		parent.is_attacking = true
		
	
	if Input.is_action_just_pressed("jump"):
		parent.velocity.y = jump_velocity
		parent.can_double_jump = true	
		parent.jump_count -= 1	
	
	pass 


func _on_air_state_state_physics_processing(delta: float) -> void:
	
	if !parent.can_dash:
		return
	
	_gravity_and_jump_mechanic(delta)
	pass 
	
func _gravity_and_jump_mechanic(delta):

	var GRAVITY = gravity if parent.velocity.y < 0.0 else fall_gravity

	parent.velocity.y += GRAVITY * delta
	coyote_timer -= delta
	coyote_timer = clamp(coyote_timer, 0, coyote_time)
	
	if Input.is_action_just_pressed("jump") and coyote_timer > 0.0:
		parent.velocity.y = jump_velocity
		coyote_timer = 0.0
		parent.jump_count -= 1
		parent.can_double_jump = false
		print("1")
		
	if Input.is_action_just_pressed("jump") and parent.jump_count > 0 and coyote_timer == 0.0:
		parent.velocity.y = double_jump_velocity
		parent.jump_count -= 1
		parent.can_double_jump = false		
		print("2")
		
	if Input.is_action_just_released("jump") and parent.velocity.y <= 0.0:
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
