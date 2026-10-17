extends Node

@onready var hud = $Hud


func _ready():
	var enemies = get_tree().get_nodes_in_group("enemies")
	hud.set_enemy_count(enemies.size())
	for enemy in enemies:
		enemy.enemy_defeated.connect(hud.enemy_defeated)
