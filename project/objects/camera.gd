extends Node3D

@export var follow := Vector3(0, 2, 8)
@export var follow_speed := 5.0

var target: RigidBody3D

func _process(delta):
	if target == null:
		return

	var target_position = target.global_position + follow

	global_position = global_position.lerp(
		target_position,
		follow_speed * delta
	)

	look_at(target.global_position, Vector3.UP)
