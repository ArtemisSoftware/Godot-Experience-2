extends Node


func _on_double_jump_state_entered() -> void:
	get_parent().animation_player.play("Double_Jump")
	pass
