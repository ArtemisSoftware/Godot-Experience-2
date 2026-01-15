extends Node

@export var state_chart: StateChart
@export var animated_sprite_2d: AnimatedSprite2D
@export var parent: CharacterBody2D



func _ready() -> void:
	pass 

func _transition():
	if parent.is_on_floor():
		state_chart.send_event("ground")
	else:
		state_chart.send_event("air")			
	pass


#--------------------------
#SIGNALS

func _on_ground_state_state_physics_processing(delta: float) -> void:
	if parent._set_direction().x != 0:
		state_chart.send_event("run")
	else:
		state_chart.send_event("idle")			
	pass 


func _on_air_state_state_physics_processing(delta: float) -> void:

	if parent.velocity.y > 0.0:
		state_chart.send_event("fall")
	else:
		if parent.can_double_jump == false:
			state_chart.send_event("double_jump")	
		else:
			state_chart.send_event("jump")	
	pass # Replace with function body.
