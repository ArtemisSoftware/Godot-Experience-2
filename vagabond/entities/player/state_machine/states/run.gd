extends Node

@export var speed: float = 90.0
@export var acceleration: float = 70.0

func _on_run_state_entered() -> void:
	get_parent().animation_player.play("Run")
	pass


func _on_run_state_physics_processing(delta: float) -> void:
	var player = get_parent().parent
	player.velocity.x = lerp(player.velocity.x, player._set_direction().x * speed, acceleration * delta)
	pass 
