extends Control

@onready var level_1: TextureButton = $levelselectionpanel/Level1
@onready var level_2: TextureButton = $levelselectionpanel/Level2
@onready var level_3: TextureButton = $levelselectionpanel/Level3


func _ready() -> void:
	update_level_buttons()


# Update locked and unlocked levels
func update_level_buttons() -> void:
	# Level 1 is always unlocked
	level_1.disabled = false

	# Level 2 unlocks after completing Level 1
	level_2.disabled = GameData.highest_unlocked_level < 2

	# Level 3 unlocks after completing Level 2
	level_3.disabled = GameData.highest_unlocked_level < 3


# Level 1 button
func _on_level_1_pressed() -> void:
	ButtonSound.play_click()
	start_level(1)


# Level 2 button
func _on_level_2_pressed() -> void:
	ButtonSound.play_click()
	start_level(2)


# Level 3 button
func _on_level_3_pressed() -> void:
	ButtonSound.play_click()
	start_level(3)


# Start the selected level
func start_level(level: int) -> void:
	# Prevent locked levels from opening
	if level > GameData.highest_unlocked_level:
		return

	# Save selected level
	GameData.current_level = level

	# Reset score and timer
	GameData.reset_game()

	var scene_path: String = ""

	match level:
		1:
			scene_path = "res://main_level.tscn"
		2:
			scene_path = "res://level_2.tscn"
		3:
			scene_path = "res://level_3.tscn"
		_:
			return

	# Check if scene exists
	if not ResourceLoader.exists(scene_path):
		push_error("Level scene not found: " + scene_path)
		return

	# Open selected level
	get_tree().change_scene_to_file(scene_path)

func _on_back_pressed() -> void:
	ButtonSound.play_click()
	get_tree().change_scene_to_file("res://main_menu.tscn")
