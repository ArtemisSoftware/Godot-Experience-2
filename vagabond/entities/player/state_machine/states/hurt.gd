extends Node

@onready var hurt_box: Area2D = $"../../../Body/Hurt Box"

func _on_hurt_box_area_entered(area: Area2D) -> void:
	get_parent().parent.is_hurt = true
	get_parent().parent.can_attack = true
	get_parent().parent.can_dash = true
		
	hurt_box._damage(area.damage)
	pass 


func _on_hurt_state_entered() -> void:
	get_parent().parent.velocity = Vector2.ZERO 	
	get_parent().animation_player.play("Hurt")
	pass 
