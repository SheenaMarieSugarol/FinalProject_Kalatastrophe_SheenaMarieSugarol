extends Control

const WASTE_ITEMS = preload("res://wasteitems.tscn")
const TOTAL_SLOTS = 6
const ITEM_MARGIN = 60.0

@export var current_level: int = 1

@onready var waste_panel: Control = $WastePanel
@onready var pause_menu: Control = $PauseMenu
@onready var waste_container: Node2D = $WasteContainer
@onready var target_label: Label = $TargetScore/Label
@onready var score_label: Label = $Score/Label
@onready var timer_label: Label = $GameTimer/Label
@onready var game_timer: Timer = $GameTimer/Timer
@onready var trash_display: Node2D = $TrashDisplay
@onready var correct_sound: AudioStreamPlayer2D = $CorrectSound
@onready var incorrect_sound: AudioStreamPlayer2D = $IncorrectSound
@onready var score_effect: Label = $Score/ScoreEffect

var score_effect_tween: Tween
var score_effect_start_position: Vector2

var time_left: int = 60
var level_time: int = 60
var total_items: int = 10
var items_spawned: int = 0
var items_sorted: int = 0

var score: int = 0
var points_per_item: int = 5
var target_points: int = 30
var penalty_points: int = 5

var game_active: bool = true

var active_items: Array = []
var used_items: Array = []

# WASTE ITEMS
var wasteitems: Array = [

	# PAPER WASTE
	{
		"texture": preload("res://assets/wasteitems/paper.tres"),
		"category": "paper"
	},
	{
		"texture": preload("res://assets/wasteitems/papercup.tres"),
		"category": "paper"
	},
	{
		"texture": preload("res://assets/wasteitems/eggtray.tres"),
		"category": "paper"
	},
	{
		"texture": preload("res://assets/wasteitems/paperbag.tres"),
		"category": "paper"
	},
	{
		"texture": preload("res://assets/wasteitems/mail.tres"),
		"category": "paper"
	},
	{
		"texture": preload("res://assets/wasteitems/newspaper.tres"),
		"category": "paper"
	},
	{
		"texture": preload("res://assets/wasteitems/banana.tres"),
		"category": "paper"
	},
	{
		"texture": preload("res://assets/wasteitems/pizzabox.tres"),
		"category": "paper"
	},
	{
		"texture": preload("res://assets/wasteitems/tissue.tres"),
		"category": "paper"
	},
	{
		"texture": preload("res://assets/wasteitems/milkdrink.tres"),
		"category": "paper"
	},

	# GLASS WASTE
	{
		"texture": preload("res://assets/wasteitems/crackedglass.tres"),
		"category": "glass"
	},
	{
		"texture": preload("res://assets/wasteitems/glasscontainer.tres"),
		"category": "glass"
	},
	{
		"texture": preload("res://assets/wasteitems/wineglass.tres"),
		"category": "glass"
	},
	{
		"texture": preload("res://assets/wasteitems/glassbottle.tres"),
		"category": "glass"
	},
	{
		"texture": preload("res://assets/wasteitems/glasspiece.tres"),
		"category": "glass"
	},
	{
		"texture": preload("res://assets/wasteitems/plate.tres"),
		"category": "glass"
	},
	{
		"texture": preload("res://assets/wasteitems/mirror.tres"),
		"category": "glass"
	},
	{
		"texture": preload("res://assets/wasteitems/crackedgoggles.tres"),
		"category": "glass"
	},
	{
		"texture": preload("res://assets/wasteitems/medicinebottle.tres"),
		"category": "glass"
	},
	{
		"texture": preload("res://assets/wasteitems/perfumebottle.tres"),
		"category": "glass"
	},

	# METAL WASTE
	{
		"texture": preload("res://assets/wasteitems/emptycan.tres"),
		"category": "metal"
	},
	{
		"texture": preload("res://assets/wasteitems/can.tres"),
		"category": "metal"
	},
	{
		"texture": preload("res://assets/wasteitems/foilcontainer.tres"),
		"category": "metal"
	},
	{
		"texture": preload("res://assets/wasteitems/opencan.tres"),
		"category": "metal"
	},
	{
		"texture": preload("res://assets/wasteitems/easyopencap.tres"),
		"category": "metal"
	},
	{
		"texture": preload("res://assets/wasteitems/razor.tres"),
		"category": "metal"
	},
	{
		"texture": preload("res://assets/wasteitems/scissor.tres"),
		"category": "metal"
	},
	{
		"texture": preload("res://assets/wasteitems/spamcan.tres"),
		"category": "metal"
	},
	{
		"texture": preload("res://assets/wasteitems/crumpledcan.tres"),
		"category": "metal"
	},

	# PLASTIC WASTE
	{
		"texture": preload("res://assets/wasteitems/plasticbottle.tres"),
		"category": "plastic"
	},
	{
		"texture": preload("res://assets/wasteitems/wrapper.tres"),
		"category": "plastic"
	},
	{
		"texture": preload("res://assets/wasteitems/plasticbag.tres"),
		"category": "plastic"
	},
	{
		"texture": preload("res://assets/wasteitems/straw.tres"),
		"category": "plastic"
	},
	{
		"texture": preload("res://assets/wasteitems/plasticmilkdrink.tres"),
		"category": "plastic"
	},
	{
		"texture": preload("res://assets/wasteitems/yogurtcup.tres"),
		"category": "plastic"
	},
	{
		"texture": preload("res://assets/wasteitems/plasticcontainer.tres"),
		"category": "plastic"
	},
	{
		"texture": preload("res://assets/wasteitems/plasticcup.tres"),
		"category": "plastic"
	},

	# HAZARDOUS WASTE
	{
		"texture": preload("res://assets/wasteitems/thermometer.tres"),
		"category": "hazardous"
	},
	{
		"texture": preload("res://assets/wasteitems/mask.tres"),
		"category": "hazardous"
	},
	{
		"texture": preload("res://assets/wasteitems/chemical.tres"),
		"category": "hazardous"
	},
	{
		"texture": preload("res://assets/wasteitems/capsules.tres"),
		"category": "hazardous"
	},
	{
		"texture": preload("res://assets/wasteitems/bulb.tres"),
		"category": "hazardous"
	},
	{
		"texture": preload("res://assets/wasteitems/battery.tres"),
		"category": "hazardous"
	},
	
	{
		"texture": preload("res://assets/wasteitems/paint.tres"),
		"category": "hazardous"
	},
	{
		"texture": preload("res://assets/wasteitems/lighter.tres"),
		"category": "hazardous"
	},
	{
		"texture": preload("res://assets/wasteitems/flammablegas.tres"),
		"category": "hazardous"
	},
]

# INITIALIZE GAME
func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_to_group("game_manager")

	get_tree().paused = false
	pause_menu.hide()

	game_active = true

	# Initialize score animation
	score_effect_start_position = score_effect.position
	score_effect.modulate = Color.WHITE
	score_effect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	score_effect.hide()

	# Get selected level from GameData
	current_level = GameData.current_level

	# Reset gameplay values
	score = 0
	items_spawned = 0
	items_sorted = 0
	active_items.clear()
	used_items.clear()

	# Load current level settings
	setup_level()

	# Save target score for Level Complete panel
	GameData.target_score = target_points
	GameData.score = 0

	# Configure game timer
	game_timer.one_shot = true
	game_timer.process_callback = Timer.TIMER_PROCESS_IDLE
	game_timer.wait_time = float(level_time)

	# Connect timer signal
	if not game_timer.timeout.is_connected(
		_on_game_timer_timeout
	):
		game_timer.timeout.connect(
			_on_game_timer_timeout
		)

	# Update score display
	update_score_label()

	# Spawn six initial items
	for i in range(TOTAL_SLOTS):
		spawn_item_in_slot(i)

	# Start game timer
	start_timer()


# LEVEL CONFIGURATION
func setup_level() -> void:
	match current_level:
		1:
			total_items = 10
			level_time = 60
			target_points = 25

		2:
			total_items = 15
			level_time = 30
			target_points = 60

		3:
			total_items = 20
			level_time = 30
			target_points = 70

		_:
			total_items = 10
			level_time = 60
			target_points = 30

	time_left = level_time

	# Save the correct target points
	GameData.target_score = target_points

	# Update the target points displayed on screen
	target_label.text = str(target_points)

	print("Current Level: ", current_level)
	print("Time Limit: ", level_time)
	print("Total Items: ", total_items)
	print("Target Points: ", target_points)


# UPDATE SCORE
func update_score_label() -> void:
	score_label.text = str(score)


# PAUSE BUTTON
func _on_pause_pressed() -> void:
	if not game_active:
		return

	ButtonSound.play_click()

	pause_menu.show()
	get_tree().paused = true


# START TIMER
func start_timer() -> void:
	time_left = level_time

	game_timer.stop()
	game_timer.start(float(level_time))

	update_timer_label()


# UPDATE TIMER EVERY FRAME
func _process(_delta: float) -> void:
	if not game_active:
		return

	if game_timer.is_stopped():
		return

	var remaining: int = int(
		ceil(game_timer.time_left)
	)

	if remaining != time_left:
		time_left = remaining
		update_timer_label()


# UPDATE TIMER LABEL
func update_timer_label() -> void:
	timer_label.text = str(time_left)


# TIMER FINISHED
func _on_game_timer_timeout() -> void:
	if not game_active:
		return

	time_left = 0
	update_timer_label()

	if score >= target_points:
		level_complete()
	else:
		game_over()


# SPAWN WASTE ITEM
func spawn_item_in_slot(slot_index: int) -> void:
	if not game_active:
		return

	if slot_index < 0 or slot_index >= TOTAL_SLOTS:
		return

	if items_spawned >= total_items:
		return

	var available_items: Array = []

	# ONLY SELECT WASTE ITEMS THAT HAVE NEVER APPEARED
	for waste in wasteitems:
		if not used_items.has(waste["texture"]):
			available_items.append(waste)

	# CHECK IF THERE ARE STILL UNUSED ITEMS
	if available_items.is_empty():
		push_warning("No unused waste items available.")
		return

	# RANDOMLY SELECT AN UNUSED WASTE ITEM
	var selected: Dictionary = available_items.pick_random()

	var item = WASTE_ITEMS.instantiate()

	waste_container.add_child(item)

	# ASSIGN TEXTURE AND CATEGORY
	var sprite: Sprite2D = item.get_node("Sprite2D")
	sprite.texture = selected["texture"]
	item.category = selected["category"]

	var panel_rect: Rect2 = waste_panel.get_global_rect()

	# HORIZONTAL SPACING
	var spacing: float = (
		panel_rect.size.x - ITEM_MARGIN * 2.0
	) / float(TOTAL_SLOTS - 1)

	# CONVEYOR GROUND POSITION
	var conveyor_ground_y: float = (
		panel_rect.position.y
		+ panel_rect.size.y / 2.0
		+ 50.0
	)

	# CALCULATE SPRITE BOTTOM
	var sprite_bottom_y: float = sprite.to_global(
		Vector2(
			sprite.get_rect().get_center().x,
			sprite.get_rect().end.y)
	).y

	var bottom_offset: float = (
		sprite_bottom_y - item.global_position.y)

	# POSITION WASTE ITEM
	item.global_position = Vector2(
		panel_rect.position.x + ITEM_MARGIN
		+ slot_index * spacing,
		conveyor_ground_y - bottom_offset
	)

	item.z_index = 5
	item.start_position = item.global_position

	item.set_meta("slot_index", slot_index)
	item.set_meta("sorted", false)

	# TRACK CURRENTLY ACTIVE ITEMS
	active_items.append(selected["texture"])

	# REMEMBER ALL PREVIOUSLY SPAWNED ITEMS
	used_items.append(selected["texture"])

	items_spawned += 1

	print("Items spawned: ", items_spawned, "/", total_items)


# CHECK SORTED ITEM
func submit_item(item, bin) -> void:
	if not game_active:
		return

	if not is_instance_valid(item):
		return

	if not is_instance_valid(bin):
		return

	if item.get_meta("sorted", false):
		return

	if item.category == bin.bin_type:
		item.set_meta("sorted", true)

		# Play correct sorting sound
		if is_instance_valid(correct_sound):
			correct_sound.play()

		var slot_index: int = int(
			item.get_meta("slot_index", 0)
		)

		active_items.erase(
			item.get_node("Sprite2D").texture
		)

		item.queue_free()

		items_sorted += 1

		add_score(points_per_item)

		print("Items sorted: ", items_sorted, "/", total_items)

		# Continue playing after reaching target points
		if score >= target_points:
			print("Target reached! Keep sorting!")

		# End game when all waste items are sorted
		if items_sorted >= total_items:
			if score >= target_points:
				level_complete()
			else:
				game_over()

			return

		# Spawn next waste item
		call_deferred(
			"spawn_item_in_slot",
			slot_index
		)

	else:
		print("Wrong bin!")
		
		incorrect_sound.play()
		
		update_score_label()
	
		# Return waste item to original position
		item.global_position = item.start_position


# ADD SCORE
func add_score(points: int) -> void:
	if not game_active:
		return

	# Increase score
	score += points
	GameData.score = score

	# Update score display
	update_score_label()

	# Show green +5 animation
	show_score_effect()


# GAME OVER
func game_over() -> void:
	if not game_active:
		return

	game_active = false
	game_timer.stop()

	# Save final results
	ResultData.final_score = score
	ResultData.target_score = target_points
	ResultData.current_level = current_level

	# Update existing GameData
	GameData.score = score
	GameData.final_points = score
	GameData.target_score = target_points
	GameData.current_level = current_level

	# Unpause before changing scenes
	get_tree().paused = false

	# Open Game Over scene
	get_tree().change_scene_to_file(
		"res://game_over.tscn"
	)


# LEVEL COMPLETE
func level_complete() -> void:
	if not game_active:
		return

	game_active = false
	game_timer.stop()

	ResultData.final_score = score
	ResultData.target_score = target_points
	ResultData.current_level = current_level

	# Save score and target
	GameData.final_points = score
	GameData.target_score = target_points
	GameData.current_level = current_level

	# Unlock next level
	if score >= target_points:
		GameData.unlock_next_level()

	get_tree().paused = false

	get_tree().change_scene_to_file(
		"res://level_complete.tscn"
	)
	
func show_score_effect() -> void:
	# Stop previous animation
	if score_effect_tween and score_effect_tween.is_valid():
		score_effect_tween.kill()

	# Reset position and opacity
	score_effect.position = score_effect_start_position
	score_effect.modulate = Color.WHITE

	# Display positive points
	score_effect.text = "+" + str(points_per_item)

	score_effect.show()

	# Create animation
	score_effect_tween = create_tween()
	score_effect_tween.set_parallel(true)

	# Float upward
	score_effect_tween.tween_property(
		score_effect,
		"position:y",
		score_effect_start_position.y - 45.0,
		1.0
	)

	# Fade out
	score_effect_tween.tween_property(
		score_effect,
		"modulate:a",
		0.0,
		1.0
	)

	# Hide after animation
	score_effect_tween.chain().tween_callback(
		score_effect.hide
	)
