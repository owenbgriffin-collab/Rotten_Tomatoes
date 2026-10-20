extends Node

@onready var hud = $Hud
@onready var cam = $CameraPivot


func _ready():
	var enemies = get_tree().get_nodes_in_group("enemies")
	hud.set_enemy_count(enemies.size())

	for enemy in enemies:
		enemy.enemy_defeated.connect(hud.enemy_defeated)
		enemy.enemy_defeated.connect(_on_enemy_defeated)

func _on_enemy_defeated():
	cam.shake()
