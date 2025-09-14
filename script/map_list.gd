extends Node2D

@onready var sprite1 = $Btd2Level1
@onready var sprite2 = $Btd2Level2
@onready var level_name = $Btd2Level2/level_name/level_name
@onready var under_construct = $under_construct
@onready var area2d = $Area2D

var level_list = 0

func _ready() -> void:
	match level_list:
		0:
			level_name.text = "Doggie Meadow"
			sprite1.texture = load("res://sprite/btd2_level1.png")
		1:
			level_name.text = "Winter Barks"
			sprite1.texture = load("res://sprite/btd_level2.png")
		2:
			level_name.text = "Dogs"
			sprite1.texture = load("res://sprite/btd_level3.png")
		3:
			level_name.text = "Another Dog"
			sprite1.texture = load("res://sprite/btd_level4.png")
		4:
			level_name.text = "Dog Field"
			sprite1.texture = load("res://sprite/btd_level5.png")
		5:
			area2d.get_child(0).disabled = true
			under_construct.visible = true
			level_name.text = "#Ruff!"
			sprite1.texture = load("res://sprite/btd_level6.png")
		6:
			level_name.text = "I'm out of ideas!"
			

func delay_size(time:float) -> void:
	await get_tree().create_timer(time).timeout
	var size_tween = create_tween()
	size_tween.tween_property(self, "scale", Vector2(1, 1), 1).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUINT)

func gone() -> void:
	var size_tween = create_tween()
	size_tween.tween_property(self, "scale", Vector2(0, 0), 0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUINT)
	await size_tween.finished
	self.queue_free()

func _on_area_2d_mouse_entered() -> void:
	var big_tween1 = create_tween()
	big_tween1.tween_property(sprite1, "scale", Vector2(0.25, 0.25), 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	var big_tween2 = create_tween()
	big_tween2.tween_property(sprite2, "scale", Vector2(0.27, 0.27), 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	var light_tween1 = create_tween()
	light_tween1.tween_property(sprite1, "modulate", Color(1.1, 1.1, 1.1, 1.0), 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	var light_tween2 = create_tween()
	light_tween2.tween_property(sprite2, "modulate", Color(1.1, 1.1, 1.1, 1.0), 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)

func _on_area_2d_mouse_exited() -> void:
	var big_tween1 = create_tween()
	big_tween1.tween_property(sprite1, "scale", Vector2(0.23, 0.23), 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	var big_tween2 = create_tween()
	big_tween2.tween_property(sprite2, "scale", Vector2(0.25, 0.25), 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	var light_tween1 = create_tween()
	light_tween1.tween_property(sprite1, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	var light_tween2 = create_tween()
	light_tween2.tween_property(sprite2, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if global.no_action:
		return
	if event is InputEventMouseButton and event.pressed:
		#print(level_list)
		if event.button_index == MOUSE_BUTTON_LEFT:
			global.cur_level = level_list
			global.page = 2
