extends RigidBody3D

signal enemy_defeated

@onready var defeated_sound = $DefeatedSound

func _physics_process(_delta):
	if global_position.y <= 0.5:
		print("DEFEATED")

		enemy_defeated.emit()
		defeated_sound.play()
		set_physics_process(false)
		await defeated_sound.finished
		queue_free()
