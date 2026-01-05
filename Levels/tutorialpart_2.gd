extends Node2D

var y_speed = -500

func _process(delta: float) -> void:
	$LineOne.global_position.y += y_speed*delta
	$LineTwo.global_position.y += y_speed*delta
	
func _ready() -> void:
	$Particle/GPUParticles2D1.emitting = false
	$Particle/GPUParticles2D3.emitting = true
	print("4 shorts, cmon you got this")
