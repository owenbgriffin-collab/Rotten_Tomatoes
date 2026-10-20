extends Node3D

@export var follow := Vector3(0, 2, 8)
@export var follow_speed := 5.0

var target: Node3D
var shake_time := 0.0


func _process(delta):
	# Camera follows the tomato
	if target != null:
		var target_position = target.global_position + follow
		global_position = global_position.lerp(
		target_position,
		follow_speed * delta)
		look_at(target.global_position, Vector3.UP)
	
	
	if shake_time > 0:
		shake_time -= delta
		position.x += randf_range(-5, 5)
		position.y += randf_range(-5, 5)


func shake():
	shake_time = 0.2
