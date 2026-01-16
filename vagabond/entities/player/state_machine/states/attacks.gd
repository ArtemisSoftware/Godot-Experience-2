extends Node

#Ground attack

@onready var attack_cool_down_timer: Timer = $"../../../Attack CoolDown Timer"

var next_attack: bool = false


func _on_combo_1_state_entered() -> void:
	_attack_name("Attack_1")
	pass
	
func _on_combo_2_state_entered() -> void:
	_attack_name("Attack_2")
	pass

func _on_combo_3_state_entered() -> void:
	_attack_name("Attack_3")
	pass

func _on_combo_state_physics_processing(delta: Variant) -> void:
	_next_attack()
	get_parent().parent.velocity = Vector2.ZERO
	pass	
	
func _on_combo_state_exited() -> void:
	_end_attack()
	pass	
	
	
func _on_attack_cool_down_timer_timeout() -> void:
	get_parent().parent.can_attack = true
	pass
	
	
	
#Called om animation player
func _combo_attack_window():
	next_attack = true
	pass
	
func _attack_name(attack_name: String):
	if attack_cool_down_timer.is_stopped():
		get_parent().animation_player.play(attack_name)
		attack_cool_down_timer.start()
	
	pass	
	
func _next_attack():
	#if Input.is_action_just_pressed("attack") and next_attack == true:
	#if Input.is_action_pressed("attack") and next_attack == true:
	#get_parent().state_chart	.send_event("next")
	
	var combo_mode = get_parent().parent.combo_input_mode

	if not next_attack:
		return

	var attack_input := (Input.is_action_just_pressed("attack") if combo_mode == 0 else Input.is_action_pressed("attack"))
	
	if attack_input:
		get_parent().state_chart.send_event("next")	

	pass		
	
func _end_attack():
	next_attack = false
	attack_cool_down_timer.stop()
	pass		
