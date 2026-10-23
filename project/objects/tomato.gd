## Controls tomato projectile's physics after launch.
extends RigidBody3D

@export var max_spin := 8.0

var _hit := false


## Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.freeze = true


## Enables contact.
func _on_body_entered(_body):
	_hit = true


## Slows down spinning of the RigidBody3D after launch. 
func _physics_process(_delta):
	if angular_velocity.length() > max_spin:
		angular_velocity = angular_velocity.normalized() * max_spin
