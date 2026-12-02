extends Node

@onready var click_player: AudioStreamPlayer2D = $Click


func play_click() -> void:
	if click_player != null:
		click_player.play()
