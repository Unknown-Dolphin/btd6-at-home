extends Node2D

@onready var pause_overlay = $pause_overlay
@onready var speed_bt = $speed_bt
@onready var leave_bt = $leave_bt
@onready var pause_bt = $pause_bt

var monkey_scene = preload("res://scene/monkey.tscn")

func _ready() -> void:
	pass

func _on_speed_bt_button_up() -> void:
	if global.no_action:
		return
	match global.game_speed:
		1:
			global.game_speed = 2
			speed_bt.text = "Speed: x2"
		2:
			global.game_speed = 4
			speed_bt.text = "Speed: x4"
		4:
			global.game_speed = 1
			speed_bt.text = "Speed: x1"

func _on_leave_bt_button_up() -> void:
	if global.no_action:
		return
	global.page = 1

func _on_pause_bt_button_up() -> void:
	#print("Bye")
	if global.no_action:
		return
	if get_tree().paused:
		get_tree().paused = false
		pause_overlay.color = Color(0, 0, 0, 0)
	else:
		#print(":")
		get_tree().paused = true
		pause_overlay.color = Color(0, 0, 0, 0.2)


func _on_hero_item_input_event(_viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if global.no_action:
		return
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			var new_monkey = monkey_scene.instantiate()
			new_monkey.id = 0
			global.monkey_list.append(new_monkey)
			add_child(new_monkey)

func _on_dart_item_input_event(_viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if global.no_action:
		return
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			var new_monkey = monkey_scene.instantiate()
			new_monkey.id = 1
			global.monkey_list.append(new_monkey)
			add_child(new_monkey)
