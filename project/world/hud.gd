extends Control

@export var max_launches := 5

@onready var launch_counter = $LaunchCounter
@onready var enemy_counter = $EnemyCounter
@onready var timer_label = $Timer
@onready var game_won = $GameWon/Label
@onready var game_lost = $GameLost

var launches_left := 0
var enemies_left := 0
var game_time := 0.0
var timer_on := true


func _ready():
	launches_left = max_launches

	game_won.visible = false
	game_lost.visible = false

	update_launches()


func _process(delta):
	if timer_on:
		game_time += delta
		timer_label.text = "Time: %.1f" % game_time


func update_launches():
	launch_counter.text = "Launches Left: %d" % launches_left


func decrease_launches():
	launches_left -= 1

	update_launches()

	if launches_left <= 0:
		game_lost.visible = true


func show_win():
	game_won.visible = true
	game_won.text = ("YOU WIN!\n" +
		"Time: %.1f seconds\n" +
		"Launches left: %d"
		) % [game_time, launches_left]
	

func set_enemy_count(count):
	enemies_left = count
	enemy_counter.text = "Enemies Left: %d" % count


func enemy_defeated():
	enemies_left -= 1
	enemy_counter.text = "Enemies Left: %d" % enemies_left
	if enemies_left <= 0:
		timer_on = false
		show_win()
