extends Node

@export var dash_time: float = 0.2
@export var acceleration: float = 60.0
@export var decceleration: float = 300.0
@export var dash_force: float = 550.0

var dash_timer: float

func _ready() -> void:
	dash_timer = dash_time
	pass


func _on_dash_state_entered() -> void:
	var player: CharacterBody2D = get_parent().parent
	player.velocity = Vector2.ZERO
	get_parent().animation_player.play("Dash", -1, 1.3)
	
	await  get_tree().create_timer(0.1).timeout
	
	player.velocity.x = dash_force * player.body.scale.x
	pass


func _on_dash_state_physics_processing(delta: float) -> void:
	var player: CharacterBody2D = get_parent().parent
	dash_timer -= delta
	dash_timer = clamp(dash_timer, 0, dash_time)
	
	if dash_timer <= 0.0:
		player.velocity.x = 0.0
		get_parent().animation_player.play("Dash_End")
	pass # Replace with function body.


func _on_dash_state_exited() -> void:
	dash_timer = dash_time
	pass 
