extends Control


# PLAY BUTTON
func _on_play_pressed() -> void:
	ButtonSound.play_click()
	get_tree().change_scene_to_file("res://level_selection.tscn")


# INSTRUCTIONS BUTTON
func _on_instructions_pressed() -> void:
	ButtonSound.play_click()
	get_tree().change_scene_to_file("res://instructions.tscn")


# OPTIONS BUTTON
func _on_options_pressed() -> void:
	ButtonSound.play_click()
	get_tree().change_scene_to_file("res://options.tscn")


# LEVEL SELECTION BUTTON
func _on_level_selection_pressed() -> void:
	ButtonSound.play_click()
	get_tree().change_scene_to_file("res://level_selection.tscn")
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().quit()
