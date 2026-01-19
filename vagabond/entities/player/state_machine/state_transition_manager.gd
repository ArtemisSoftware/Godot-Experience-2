extends Node

@export var state_chart: StateChart
@export var parent: CharacterBody2D
@onready var animation_player: AnimationPlayer = $"../../Body/AnimationPlayer"



func _ready() -> void:
	pass 

func _transition():
	
	if parent.is_dead:
		state_chart.send_event("dead")
		return
		
	if parent.is_hurt:
		state_chart.send_event("hurt")
		return	
	
	if parent.is_on_floor():
		state_chart.send_event("ground")
	else:
		state_chart.send_event("air")			
	pass


#--------------------------
#SIGNALS
#--------------------------

func _on_ground_state_state_physics_processing(delta: float) -> void:
	
	if !parent.can_attack:
		state_chart.send_event("attack")
		return
		
	if Input.is_action_just_pressed("attack"):
		parent.can_attack = false			
		
		
	if !parent.can_dash:
		state_chart.send_event("dash")
		return
		
	if Input.is_action_just_pressed("dash"):
		parent.can_dash = false			
		
	if parent._set_direction().x != 0:
		state_chart.send_event("run")
	else:
		state_chart.send_event("idle")			
	pass 


func _on_air_state_state_physics_processing(delta: float) -> void:	

	if !parent.can_attack:
		state_chart.send_event("attack") 
		return
		
	if Input.is_action_just_pressed("attack"):
		parent.can_attack = false	
		
	if !parent.can_dash:
		state_chart.send_event("dash")
		return
		
	if Input.is_action_just_pressed("dash"):
		parent.can_dash = false					
		
	if parent.velocity.y >= 0.0:
		state_chart.send_event("fall")
	else:
		if parent.can_double_jump == false:
			state_chart.send_event("double_jump")	
		else:
			state_chart.send_event("jump")	
	pass 


func _on_animation_player_animation_finished(anim_name: StringName) -> void:

	if anim_name == "Double_Jump":
		state_chart.send_event("fall")

	pass
