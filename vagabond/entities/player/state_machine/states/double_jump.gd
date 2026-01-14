extends Node


func _on_double_jump_state_entered() -> void:
	get_parent().animated_sprite_2d.play("Double_Jump")
	pass # Replace with function body.
