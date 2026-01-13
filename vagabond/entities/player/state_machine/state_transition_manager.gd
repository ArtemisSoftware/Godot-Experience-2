extends Node

@export var state_chart: StateChart
@export var animated_sprite_2d: AnimatedSprite2D
@onready var parent = get_parent()

func _transition():
	
	if get_parent().is_on_floor():
		state_chart.send_event("ground")
	
		if get_parent()._set_direction().x != 0:
			state_chart.send_event("run")
		else:
			state_chart.send_event("idle")	
	else:
		state_chart.send_event("air")			
	pass
