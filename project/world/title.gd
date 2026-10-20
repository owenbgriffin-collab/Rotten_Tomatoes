extends Control

@export var world = "res://world/main.tscn"


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file(world)


func _on_quit_button_pressed() -> void:
	get_tree().quit()
