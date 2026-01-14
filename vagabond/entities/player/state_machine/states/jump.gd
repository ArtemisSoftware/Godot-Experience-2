extends Node


func _on_jump_state_entered() -> void:
	get_parent().animated_sprite_2d.play("Jump")
	pass 
