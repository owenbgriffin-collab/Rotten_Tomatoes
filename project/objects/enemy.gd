extends RigidBody3D

signal enemy_defeated

func _physics_process(_delta):
	if global_position.y <= 0.5:
		print("DEFEATED")

		enemy_defeated.emit()
		queue_free()
