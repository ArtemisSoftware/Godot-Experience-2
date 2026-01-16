extends Node


func _on_jump_state_entered() -> void:
	get_parent().animation_player.play("Jump")
	pass 
