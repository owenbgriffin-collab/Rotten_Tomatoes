extends RigidBody3D

signal enemy_defeated


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
	if global_position.y < 0.1:
		enemy_defeated.emit()
		queue_free()
