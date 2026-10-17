extends Control

@export var max_launches := 5

@onready var launch_counter = $LaunchCounter
@onready var enemy_counter = $EnemyCounter
@onready var timer_label = $Timer
@onready var game_won = $GameWon
@onready var game_lost = $GameLost

var launches_left := 0


func _ready():
	launches_left = max_launches

	game_won.visible = false
	game_lost.visible = false

	update_launches()


func update_launches():
	launch_counter.text = "Launches Left: %d" % launches_left


func decrease_launches():
	launches_left -= 1

	update_launches()

	if launches_left <= 0:
		game_lost.visible = true


func show_win():
	game_won.visible = true
