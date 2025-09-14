extends Node

@onready var start_bt = $start_bt
@onready var exit_bt = $exit_bt
@onready var return_bt = $return_bt
@onready var background = $background
@onready var level_list = $level_list
@onready var cur_level_map = $cur_level_map
@onready var menu = $side_menu

@onready var map_list = preload("res://scene/map_list.tscn")
@onready var levels = [preload("res://scene/level_1.tscn"), preload("res://scene/level_2.tscn")
					, preload("res://scene/level_3.tscn"), preload("res://scene/level_4.tscn")
					, preload("res://scene/level_5.tscn")]

var start_true = false

func _ready() -> void:
	global.connect("page_changed", Callable(self, "_on_page_changed"))

func _on_page_changed(page: int) -> void:
	for monkey in global.monkey_list:
		if monkey != null:
			monkey.queue_free()
	if page != 1:
		for child in level_list.get_children():
			child.gone()
	if page != 2:
		for map in cur_level_map.get_children():
			map.gone()
			var menu_tween = create_tween()
			menu_tween.tween_property(menu, "position:x", 500, 1.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	match page:
		0:
			global.set_no_action(1)
			var start_tween = create_tween()
			start_tween.tween_property(start_bt, "position:y", 813, 1.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUART)
			var exit_tween = create_tween()
			exit_tween.tween_property(exit_bt, "position:y", 961, 1.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUART)
			var bg_tween = create_tween() 
			bg_tween.tween_property(background, "modulate:a", 1, 1).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUART)
			var re_tween = create_tween()
			re_tween.tween_property(return_bt, "position:y", -200, 1.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUART)
			await get_tree().create_timer(1).timeout
		1:
			global.set_no_action(1)
			for i in range(global.num_map):
				var new_level = map_list.instantiate()
				#print(new_level)
				#print(new_level.get_child(1))
				new_level.level_list = i
				new_level.position = Vector2(390 + (570 * i) - (1710 * (int(i/3))), 400 + (int(i / 3)) * 350)
				new_level.scale *= 0
				#print(new_level.position)
				#print(int(i/3))
				level_list.add_child(new_level)
				new_level.delay_size(0.12 * i)
			
			var start_tween = create_tween()
			start_tween.tween_property(start_bt, "position:y", 1500, 2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUART)
			var exit_tween = create_tween()
			exit_tween.tween_property(exit_bt, "position:y", 1550, 2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUART)
			var bg_tween = create_tween()
			bg_tween.tween_property(background, "modulate:a", 0, 1).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUART)
			var re_tween = create_tween()
			re_tween.tween_property(return_bt, "position:y", 80, 1.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUART)
			await get_tree().create_timer(1).timeout
			return_bt.disabled = false
		2:
			global.set_no_action(1)
			var re_tween = create_tween()
			re_tween.tween_property(return_bt, "position:y", -200, 1.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUART)
			var menu_tween = create_tween()
			menu_tween.tween_property(menu, "position:x", 0, 1.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
			var new_level = levels[global.cur_level].instantiate()
			cur_level_map.add_child(new_level)
			new_level.begin()

func _on_start_bt_button_up() -> void:
	if global.no_action:
		return
	global.page = 1

func _on_exit_bt_button_up() -> void:
	if global.no_action:
		return
	#get_tree().quit()

func _on_return_bt_button_up() -> void:
	if global.no_action:
		return
	global.page = 0
