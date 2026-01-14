extends CharacterBody2D


@export var body: Node2D
@export var state_transition: Node


@export var gravity: float = 380.0
@export var fall_gravity: float = 520.0
@export var jump_velocity: float = -190.0
@export var double_jump_velocity: float = -205.0
@export var var_jump_multiplier: float = 0.5
@export var coyote_time: float = 0.3
@export var max_jump_count: int = 2

var coyote_timer: float
var jump_count: int
var can_double_jump: bool = true
var input_direction: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	jump_count = max_jump_count
	coyote_timer = coyote_time 
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	state_transition._transition()
	_gravity_and_jump_mechanic(delta)
	move_and_slide()
	pass	

func _set_direction() -> Vector2:
	var action_strength_right = Input.get_action_strength("right")
	var action_strength_left = Input.get_action_strength("left")
	input_direction = Vector2(action_strength_right - action_strength_left, 0)
	return input_direction
	pass
	
func _gravity_and_jump_mechanic(delta):
		#if is_on_floor():
		#velocity.y = 0
	#else:
		#velocity.y += gravity * delta
	var GRAVITY = gravity if velocity.y < 0.0 else fall_gravity
	
	if is_on_floor():
		
		jump_count = max_jump_count
		coyote_timer = coyote_time 
		
		if Input.is_action_just_pressed("jump"):
			velocity.y = jump_velocity
			jump_count -= 1
			can_double_jump = true
	else:
		velocity.y += GRAVITY * delta
		coyote_timer -= delta
		coyote_timer = clamp(coyote_timer, 0, coyote_time)
		
		if Input.is_action_just_pressed("jump") and coyote_timer > 0.0:
			velocity.y = jump_velocity
			coyote_timer = 0.0
			jump_count -= 1
			can_double_jump = true
			
		if Input.is_action_just_pressed("jump") and jump_count > 0 and coyote_timer == 0.0:
			velocity.y = double_jump_velocity
			jump_count -= 1
			can_double_jump = false		
			
		if Input.is_action_just_released("jump") and velocity.y <= 0.0:
			velocity.y *= var_jump_multiplier				
	pass	
	
func _flip():
	if _set_direction().x != 0:
		body.scale.x = _set_direction().x
	pass	
