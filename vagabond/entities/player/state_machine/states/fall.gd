extends Node


func _on_fall_state_entered() -> void:
	get_parent().animated_sprite_2d.play("Fall")
	pass # Replace with function body.
