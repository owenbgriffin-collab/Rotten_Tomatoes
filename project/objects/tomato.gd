extends RigidBody3D

@export var max_spin := 8.0

var hit := false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Tomato ready")
	self.freeze = true


func _on_body_entered(_body):
	print("HIT: ")
	hit = true


func _physics_process(_delta):
	if angular_velocity.length() > max_spin:
		angular_velocity = angular_velocity.normalized() * max_spin
