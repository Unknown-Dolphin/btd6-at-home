extends Node

var monkey_list = []

signal page_changed(new_page: int)

var page = 0:
	set(value):
		if page != value:
			page = value
			#print("Bye")
			emit_signal("page_changed", page)

var game_speed = 1
var num_map = 6
var cur_level = 0

var no_action = false

func set_no_action(time: float) -> void:
	no_action = true
	await get_tree().create_timer(time).timeout
	#print("Hi")
	no_action = false
