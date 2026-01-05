extends Node2D
var alpha = 0
var alpha_speed = 0.8
var default_modulate = 0
var desired_modulate = 1
var blackout = false
var clear_screen = true
var y_speed = -500

func _ready() -> void:
	$Song.play()

func _process(delta: float) -> void:
	$LineOne.global_position.y += y_speed*delta
	$LineTwo.global_position.y += y_speed*delta
	$Blackout.global_position.y += y_speed*delta
	#print($Blackout.self_modulate.a)
	if clear_screen:
		if alpha < 1:
			alpha += delta * alpha_speed
			var new_mod = lerpf(desired_modulate, default_modulate, alpha)
			$Blackout.self_modulate.a = new_mod
		else:
			#print("screen clear")
			clear_screen = false
			alpha = 0
	if blackout:
		alpha += delta * alpha_speed
		var new_mod = lerpf(default_modulate, desired_modulate, alpha)
		$Blackout.self_modulate.a = new_mod

func start_asteroids():
	$Asteroid_Spawn.start()

func stop_asteroids():
	$Asteroid_Spawn.stop()

func spin_ccw():
	$Camera2D.ccw_spin_mode = true

func spin_cw():
	$Camera2D.cw_spin_mode2 = true

func zoom_out():
	$Camera2D.zoom_out_mode = true

func zoom_in():
	$Camera2D.zoom_in_mode = true

func _on_asteroid_spawn_timeout() -> void:
	$AsteroidSpawner.spawn_alot(10)


func _on_rhythm_end() -> void:
	#print("blackout")
	blackout = true


func _on_asteroid_start_timeout() -> void:
	start_asteroids()


func _on_asteroid_stop_timeout() -> void:
	stop_asteroids()



func _on_spin_start_timeout() -> void:
	spin_ccw()


func _on_zoom_out_timer_timeout() -> void:
	zoom_out()

func change_all_particle(value):
	$Particle.change_particle(value)
	$Particle2.change_particle(value)
	$Particle3.change_particle(value)
	$Particle4.change_particle(value)
	$Particle5.change_particle(value)
	$Particle6.change_particle(value)
	$Particle7.change_particle(value)
	$Particle8.change_particle(value)
	$Particle9.change_particle(value)
	

func _on_rhythm_faster() -> void:
	$AnimationPlayer.play("Faster")
	#change_all_particle(3)


func _on_rhythm_slower() -> void:
	$AnimationPlayer.play("Slower")
	#change_all_particle(1)


func _on_rhythm_fast() -> void:
	change_all_particle(2)


func _on_rhythm_slow() -> void:
	change_all_particle(2)


func _on_rhythm_normal_fast() -> void:
	change_all_particle(3)


func _on_rhythm_normal_slow() -> void:
	change_all_particle(1)
