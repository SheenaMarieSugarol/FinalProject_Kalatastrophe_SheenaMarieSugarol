extends Control

@onready var music_slider: HSlider = $Panel/Music/HSlider
@onready var music_label: Label = $Panel/Music/Label

@onready var sound_slider: HSlider = $Panel/Sound/HSlider
@onready var sound_label: Label = $Panel/Sound/Label

@onready var ambient_slider: HSlider = $Panel/Ambient/HSlider
@onready var ambient_label: Label = $Panel/Ambient/Label


func _ready() -> void:
	setup_slider(music_slider, music_label, "Music")
	setup_slider(sound_slider, sound_label, "Sound")
	setup_slider(ambient_slider, ambient_label, "Ambient")

	# Connect sliders only if not already connected.
	if not music_slider.value_changed.is_connected(_on_music_changed):
		music_slider.value_changed.connect(_on_music_changed)

	if not sound_slider.value_changed.is_connected(_on_sound_changed):
		sound_slider.value_changed.connect(_on_sound_changed)

	if not ambient_slider.value_changed.is_connected(_on_ambient_changed):
		ambient_slider.value_changed.connect(_on_ambient_changed)


# INITIALIZE SLIDERS
func setup_slider(slider: HSlider, label: Label, bus_name: String) -> void:
	slider.min_value = 0
	slider.max_value = 100
	slider.step = 1

	var bus_index: int = AudioServer.get_bus_index(bus_name)

	if bus_index == -1:
		push_warning("Audio bus not found: " + bus_name)
		slider.set_value_no_signal(100)
	else:
		var volume: float = AudioServer.get_bus_volume_linear(bus_index)
		slider.set_value_no_signal(round(volume * 100))

	label.text = str(int(slider.value)) + "%"


# MUSIC SLIDER
func _on_music_changed(value: float) -> void:
	update_volume("Music", value, music_label)


# SOUND SLIDER
func _on_sound_changed(value: float) -> void:
	update_volume("Sound", value, sound_label)


# AMBIENT SLIDER
func _on_ambient_changed(value: float) -> void:
	update_volume("Ambient", value, ambient_label)


# UPDATE VOLUME
func update_volume(bus_name: String, value: float, label: Label) -> void:
	label.text = str(int(value)) + "%"

	var bus_index: int = AudioServer.get_bus_index(bus_name)

	if bus_index == -1:
		push_warning("Audio bus not found: " + bus_name)
		return

	AudioServer.set_bus_volume_linear(bus_index, value / 100.0)


# BACK BUTTON
func _on_back_pressed() -> void:
	ButtonSound.play_click()
	get_tree().change_scene_to_file("res://main_menu.tscn")
