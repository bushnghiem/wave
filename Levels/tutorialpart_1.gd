extends Node2D

var y_speed = -500

func _process(delta: float) -> void:
	$LineOne.global_position.y += y_speed*delta
	$LineTwo.global_position.y += y_speed*delta

func _ready() -> void:
	print("4 normals, cmon you got this")
