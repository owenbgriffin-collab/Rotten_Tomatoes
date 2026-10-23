extends Control

@export var main : PackedScene


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_packed(main)


func _on_quit_button_pressed() -> void:
	get_tree().quit()
