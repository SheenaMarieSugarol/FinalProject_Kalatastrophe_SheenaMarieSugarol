extends Node

var score: int = 0
var final_points: int = 0
var target_score: int = 30

var current_level: int = 1
var highest_unlocked_level: int = 1

var time_left: int = 60


func get_level_time() -> int:
	match current_level:
		1:
			return 60
		2:
			return 30
		3:
			return 25
		_:
			return 60


func reset_game() -> void:
	score = 0
	final_points = 0
	time_left = get_level_time()


func unlock_next_level() -> void:
	if current_level < 3:
		highest_unlocked_level = max(
			highest_unlocked_level,
			current_level + 1
		)
