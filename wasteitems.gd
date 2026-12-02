extends Area2D

var dragging = false
var category = ""
var start_position = Vector2.ZERO


func _ready():
	input_pickable = true


func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			print("WASTE ITEM CLICKED!")

			# START DRAGGING
			dragging = true
			get_viewport().set_input_as_handled()


func _process(_delta):
	if dragging:
		global_position = get_global_mouse_position()


func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
			if dragging:
				dragging = false
				call_deferred("finish_drop")


func finish_drop():
	var mouse_position = get_global_mouse_position()

	var bins = [
		get_tree().get_first_node_in_group("blue_bin"),
		get_tree().get_first_node_in_group("yellow_bin"),
		get_tree().get_first_node_in_group("green_bin"),
		get_tree().get_first_node_in_group("red_bin"),
		get_tree().get_first_node_in_group("black_bin")
	]

	for bin in bins:
		if bin != null and bin.get_global_rect().has_point(mouse_position):
			var manager = get_tree().get_first_node_in_group(
				"game_manager"
			)

			if manager:
				manager.submit_item(self, bin)
				return

	# RETURN TO ORIGINAL POSITION
	global_position = start_position
