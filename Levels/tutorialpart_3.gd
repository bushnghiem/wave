extends Node2D
var alpha = 0
var alpha_speed = 0.5
var default_modulate = 0
var desired_modulate = 1
var blackout = false
var y_speed = -500

func _ready() -> void:
	print("alternating normals and shorts, cmon you got this")

func _process(delta: float) -> void:
	$LineOne.global_position.y += y_speed*delta
	$LineTwo.global_position.y += y_speed*delta
	if blackout:
		alpha += delta * alpha_speed
		var new_mod = lerpf(default_modulate, desired_modulate, alpha)
		$CanvasLayer/Blackout.self_modulate.a = new_mod

func _on_rhythm_end_of_tutorial() -> void:
	print("winner")
	$CanvasLayer/Label.visible = true
	blackout = true


func _on_rhythm_faster() -> void:
	$AnimationPlayer.play("Faster")
	$Particle.change_particle(3)


func _on_rhythm_slower() -> void:
	$AnimationPlayer.play("Slower")
	$Particle.change_particle(1)


func _on_rhythm_fast() -> void:
	$Particle.change_particle(2)


func _on_rhythm_slow() -> void:
	$Particle.change_particle(2)


func _on_rhythm_normal_fast() -> void:
	$Particle.change_particle(3)


func _on_rhythm_normal_slow() -> void:
	$Particle.change_particle(1)
