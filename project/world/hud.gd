extends Control

@export var return_title = "res://world/title.tscn"
@export var max_launches := 6

@onready var launch_counter = $LaunchCounter
@onready var enemy_counter = $EnemyCounter
@onready var timer_label = $Timer
@onready var game_won = $GameWon
@onready var game_won_stats = $GameWon/Label
@onready var game_lost = $GameLost
@onready var label_helper = $Label

var launches_left := 0
var enemies_left := 0
var game_time := 0.0
var timer_on := true


func _ready():
	launches_left = max_launches
	game_won.visible = false
	game_won_stats.visible = false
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
		await get_tree().create_timer(5.00).timeout
		if enemies_left > 0:
			game_lost.visible = true
			timer_on = false


func show_win():
	game_won.visible = true
	game_won_stats.visible = true
	game_won_stats.text = ("YOU WIN!\n" +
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


func _on_play_again_button_pressed() -> void:
	get_tree().reload_current_scene()


func _on_title_screen_button_pressed() -> void:
	get_tree().change_scene_to_file(return_title)


func hide_helper():
	label_helper.visible = false
	

func show_helper():
	await get_tree().create_timer(3.00).timeout
	label_helper.visible = true
