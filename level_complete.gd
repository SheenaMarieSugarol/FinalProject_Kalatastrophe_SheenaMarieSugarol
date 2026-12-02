extends Control

@onready var score_label: Label = $levelcompletepanel/Score/ScoreLabel
@onready var target_label: Label = $levelcompletepanel/TargetScore/Label

func _ready() -> void:
	# Display the player's final score
	score_label.text = str(GameData.final_points)

	# Display the target points
	target_label.text = str(GameData.target_score)
	

func _on_level_selection_pressed() -> void:
	ButtonSound.play_click()
	get_tree().change_scene_to_file("res://level_selection.tscn")


func _on_restart_pressed() -> void:
	ButtonSound.play_click()

	get_tree().paused = false

	# Restart the completed level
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


func _on_next_level_pressed() -> void:
	ButtonSound.play_click()
	get_tree().change_scene_to_file("res://level_selection.tscn")
	
