extends Control

func _ready() -> void:
	get_tree().paused = false
	show()


func _on_okbutton_pressed() -> void:
	ButtonSound.play_click()

	get_tree().paused = false

	get_tree().change_scene_to_file("res://main_menu.tscn")
