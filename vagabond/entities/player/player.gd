extends CharacterBody2D


@export var body: Node2D
@export var state_transition: Node


@export_group("Combo Settings")
@export_enum("Manual", "Auto") var combo_input_mode := 0


var input_direction: Vector2
var can_double_jump: bool = false
var can_attack: bool = true
var can_dash: bool = true

var is_attacking: bool = false
var is_falling: bool = false
var jump_count: int

var is_hurt: bool = false
var is_dead: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.player = self
	pass 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	state_transition._transition()
	
	if is_dead:
		return
	
	_flip()
	move_and_slide()
	pass	

func _set_direction() -> Vector2:
	var action_strength_right = Input.get_action_strength("right")
	var action_strength_left = Input.get_action_strength("left")
	input_direction = Vector2(action_strength_right - action_strength_left, 0)
	return input_direction
	pass
	

func _flip():
	if _set_direction().x != 0:
		body.scale.x = _set_direction().x
	pass	


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	
	if anim_name == "Dash_End":
		can_dash = true
		
	if anim_name == "Air_Dash_End":
		can_dash = true		

	if anim_name == "Hurt":
		is_hurt = false	

	pass
