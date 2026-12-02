extends Control

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	hide()


# RESUME
func _on_resume_pressed() -> void:
	ButtonSound.play_click()
	get_tree().paused = false
	hide()


# RESTART
func _on_restart_pressed() -> void:
	ButtonSound.play_click()
	get_tree().paused = false
	get_tree().reload_current_scene()


# EXIT TO MAIN MENU
func _on_exit_pressed() -> void:
	ButtonSound.play_click()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu.tscn")
