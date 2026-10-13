extends Node3D

@export var tomato_scene : PackedScene
@export var camera : Node3D

# Launch variables
var tomato : RigidBody3D
var dragging := false
var max_pull_distance := 3.5
var force := 25.0

@onready var launch_point = $LaunchPoint


# Spawns once scene finished loading
func _ready() -> void:
	call_deferred("spawn_tomato")


func spawn_tomato():
	tomato = tomato_scene.instantiate()
	get_tree().current_scene.add_child(tomato)
	tomato.global_position = launch_point.global_position
	tomato.set ("freeze", true)
	# Having camera follow tomato projectile
	camera.target = tomato
	

# Mouse input to launch tomato
func _input(event):
	if tomato == null:
		return
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				dragging = true
			else:
				if dragging:
					dragging = false
					launch_tomato()


# Mouse dragging mechanics
func _process(_delta):
	if not dragging:
		return
	var mouse_world_pos = get_mouse_world_position()
	var offset = mouse_world_pos - launch_point.global_position
	if offset.length() > max_pull_distance:
		offset = offset.normalized() * max_pull_distance
	tomato.global_position = launch_point.global_position + offset


func launch_tomato():
	var direction = launch_point.global_position - tomato.global_position
	tomato.set ("freeze", false)
	tomato.apply_central_impulse(direction * force)
	tomato = null


# Creates the mouse drag area
func get_mouse_world_position() -> Vector3:
	var camera = get_viewport().get_camera_3d()
	var mouse_pos = get_viewport().get_mouse_position()
	var ray_origin = camera.project_ray_origin(mouse_pos)
	var ray_direction = camera.project_ray_normal(mouse_pos)
	var plane = Plane(Vector3.UP, launch_point.global_position.y)
	var hit = plane.intersects_ray(ray_origin, ray_direction)
	if hit == null:
		return launch_point.global_position
	return hit
	
