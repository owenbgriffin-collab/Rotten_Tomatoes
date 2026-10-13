extends RigidBody3D

@export var max_spin := 8.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.freeze = true

func _physics_process(_delta):
	if angular_velocity.length() > max_spin:
		angular_velocity = angular_velocity.normalized() * max_spin
