extends CharacterBody2D


@export var gravity: float = 980.0
@export var body: Node2D

@export var state_transition: Node

var input_direction: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	state_transition._transition()
	_gravity(delta)
	move_and_slide()
	pass	

func _set_direction() -> Vector2:
	var action_strength_right = Input.get_action_strength("right")
	var action_strength_left = Input.get_action_strength("left")
	input_direction = Vector2(action_strength_right - action_strength_left, 0)
	return input_direction
	pass
	
func _gravity(delta):
	
	if is_on_floor():
		velocity.y = 0
	else:
		velocity.y += gravity * delta
	pass	
	
func _flip():
	if _set_direction().x != 0:
		body.scale.x = _set_direction().x
	pass	
