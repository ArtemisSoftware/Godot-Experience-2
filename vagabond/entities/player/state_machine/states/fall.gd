extends Node


func _on_fall_state_entered() -> void:
	get_parent().animation_player.play("Fall")
	pass
