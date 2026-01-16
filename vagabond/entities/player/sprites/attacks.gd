extends Node



func _on_attacks_state_entered() -> void:
	get_parent().animation_player.play("Attack_1")
	pass # Replace with function body.
