extends Node


@export var deacceleration: float = 80.0

func _on_idle_state_entered() -> void:
	get_parent().animation_player.play("Idle")
	pass


func _on_idle_state_physics_processing(delta: float) -> void:
	var player = get_parent().parent
	player.velocity.x = lerp(player.velocity.x, 0.0, deacceleration * delta)
	pass # Replace with function body.
