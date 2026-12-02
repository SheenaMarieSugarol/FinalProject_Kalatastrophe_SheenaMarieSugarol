extends Control

@onready var score_label: Label = $GameOverPanel/YourScore/Label
@onready var failed_sound = get_node_or_null("GameOverSound")


# INITIALIZE GAME OVER
func _ready() -> void:
	get_tree().paused = false

	# Display final score
	score_label.text = str(ResultData.final_score)

	# Play Game Over sound
	if failed_sound is AudioStreamPlayer or failed_sound is AudioStreamPlayer2D:
		failed_sound.play()
	else:
		push_warning("GameOverSound node not found or invalid!")


# RETRY BUTTON
func _on_retry_pressed() -> void:
	ButtonSound.play_click()

	get_tree().paused = false

	# Restart the current level
	match ResultData.current_level:
		1:
			get_tree().change_scene_to_file(
				"res://main_level.tscn"
			)

		2:
			get_tree().change_scene_to_file(
				"res://level_2.tscn"
			)

		3:
			get_tree().change_scene_to_file(
				"res://level_3.tscn"
			)

		_:
			push_error("Invalid current level")


# MAIN MENU BUTTON
func _on_main_menu_pressed() -> void:
	ButtonSound.play_click()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu.tscn")
