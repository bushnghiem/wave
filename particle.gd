extends Node2D

signal tutorial_left
signal tutorial_right

var time_counter1 = 0
var time_counter2 = 0
var time_counter3 = 0
var time_counter4 = 0
var lerp_counter = 0
var lerp_speed_multi = 0.5
var visibility_rect = Rect2(-5800, -3300, 11600, 6600)
@export var type = 0
@export var x_offset = 0
var y_speed = -500
@export var current_particle = 1
var missed = false

func _ready() -> void:
	$GPUParticles2D1.set_visibility_rect(Rect2(-5800, -3300, 11600, 6600))
	$GPUParticles2D2.set_visibility_rect(Rect2(-5800, -3300, 11600, 6600))
	$GPUParticles2D3.set_visibility_rect(Rect2(-5800, -3300, 11600, 6600))

	$GPUParticles2D1.process_material.color = Color.GREEN
	$GPUParticles2D2.process_material.color = Color.BLUE
	$GPUParticles2D3.process_material.color = Color.RED

func _process(delta: float) -> void:
	#print("position: " + str(global_position.x) + " time: " + str(time_counter4))
	#print(lerp_counter)
	global_position.y += y_speed * delta
	if type == 0:
		time_counter1 += delta
		global_position.x = normal_path1()
	elif type == 0.25:
		time_counter1 += delta
		#swapping from fast to normal left
		lerp_counter += delta * lerp_speed_multi
		global_position.x = lerpf(global_position.x, normal_path1(), lerp_counter)
		if (global_position.x > normal_path1() - 10) and (global_position.x < normal_path1() + 10):
			#print(str(global_position.x) + " is close enough to " + str(normal_path1()))
			type = 0
			lerp_counter = 0
	elif type == 0.75:
		time_counter3 += delta
		#swapping from fast to normal right
		lerp_counter += delta * lerp_speed_multi
		global_position.x = lerpf(global_position.x, normal_path2(), lerp_counter)
		if (global_position.x > normal_path2() - 10) and (global_position.x < normal_path2() + 10):
			#print(str(global_position.x) + " is close enough to " + str(fast_path1()))
			type = 2
			lerp_counter = 0
	elif type == 1:
		time_counter2 += delta
		global_position.x = fast_path1()
	elif type == 1.25:
		time_counter2 += delta
		#swapping from normal to fast left
		lerp_counter += delta * lerp_speed_multi
		global_position.x = lerpf(global_position.x, fast_path1(), lerp_counter)
		if (global_position.x > fast_path1() - 10) and (global_position.x < fast_path1() + 10):
			#print(str(global_position.x) + " is close enough to " + str(normal_path1()))
			type = 1
			lerp_counter = 0
	elif type == 1.75:
		time_counter4 += delta
		#swapping from normal to fast right
		lerp_counter += delta * lerp_speed_multi
		global_position.x = lerpf(global_position.x, fast_path2(), lerp_counter)
		if (global_position.x > fast_path2() - 10) and (global_position.x < fast_path2() + 10):
			#print(str(global_position.x) + " is close enough to " + str(fast_path1()))
			type = 3
			lerp_counter = 0
	elif type == 2:
		time_counter3 += delta
		global_position.x = normal_path2()
	elif type == 3:
		time_counter4 += delta
		global_position.x = fast_path2()
	elif type == 4:
		if global_position.x + 20 < -500 or global_position.x -20 > -500:
			time_counter1 += delta
			global_position.x = normal_path1()
		else:
			tutorial_left.emit()
			type = 5
			get_tree().paused = true
	elif type == 5:
		if global_position.x + 20 < 500 or global_position.x -20 > 500:
			time_counter1 += delta
			global_position.x = normal_path1()
		else:
			tutorial_right.emit()
			type = 4
			get_tree().paused = true
	else:
		time_counter1 += delta
		global_position.x = normal_path1()

func normal_path1():
	#Starts left at 1 note per second
	return sin(PI * time_counter1 + PI/2) * 500 + x_offset

func fast_path1():
	#Starts left at 1 note per half second or 2 per second
	return sin(2 * PI * time_counter2 + PI/2) * 250 + x_offset

func normal_path2():
	#Starts right at 1 note per second
	return sin(PI * time_counter3 + 3 * PI / 2) * 500 + x_offset

func fast_path2():
	#Starts right at 1 note per half second or 2 per second
	return sin(2 * PI * time_counter4 + 3 * PI / 2) * 250 + x_offset

func swap_to_norm_left():
	time_counter1 = 0
	type = 0.25
	#print("normal left now")

func swap_to_norm_right():
	time_counter3 = 0
	type = 0.75
	#print("normal right now")

func swap_to_fast_left():
	time_counter2 = 0
	type = 1.25
	#print("fast left now")

func swap_to_fast_right():
	time_counter4 = 0
	type = 1.75
	#print("fast right now")


func mistake():
	$Mistake.play()
	$Sprite2D.modulate = Color(1, 0, 0)
	var particle = get_node("GPUParticles2D" + str(current_particle))
	particle.emitting = false
	$AnimationPlayer.play("mistake")
	missed = true
	$ColorReset.start()

func perfect():
	$Perfect.play()
	$Sprite2D.modulate = Color(0, 1, 0)
	$AnimationPlayer.play("perfect")
	$ColorReset.start()

func good():
	$Okay.play()
	$Sprite2D.modulate = Color(1, 1, 0)
	$ColorReset.start()

func _on_color_reset_timeout() -> void:
	$Sprite2D.modulate = Color(1, 1, 1)
	$AnimationPlayer.play("RESET")
	missed = false
	var particle = get_node("GPUParticles2D" + str(current_particle))
	if !particle.emitting:
		particle.emitting = true

func change_particle(value):
	var particle = get_node("GPUParticles2D" + str(current_particle))
	particle.emitting = false
	current_particle = value
	particle = get_node("GPUParticles2D" + str(current_particle))
	if (!missed):
		particle.emitting = true
	


func _on_tutorial_rhythm_pressed_correct() -> void:
	perfect()


func _on_tutorial_rhythm_pressed_incorrect() -> void:
	mistake()
