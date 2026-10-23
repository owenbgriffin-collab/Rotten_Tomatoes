extends Node3D

@export var follow := Vector3(0, 2, 8)
@export var follow_speed := 5.0

## Duration for the camera shake(in seconds).
const SHAKE_DURATION := 0.2
## Strength of the camera shake.
const SHAKE_STRENGTH := 5.0

var target: Node3D
var _shake_time := 0.0


func _process(delta):
	if target != null:
		var target_position = target.global_position + follow
		global_position = global_position.lerp(
		target_position,
		follow_speed * delta)
		look_at(target.global_position, Vector3.UP)
	if _shake_time > 0:
		_shake_time -= delta
		position.x += randf_range(-SHAKE_STRENGTH, SHAKE_STRENGTH)
		position.y += randf_range(-SHAKE_STRENGTH, SHAKE_STRENGTH)


func shake() -> void:
	_shake_time = SHAKE_DURATION
