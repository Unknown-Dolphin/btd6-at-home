extends Node2D

@onready var bloon_store = $bloon_store

var bloon_scene = preload("res://scene/bloon.tscn")
@export var bloon_spawn_pos = Vector2(-50, 425.0)
@export var bloon_dir = Vector2(0, 1)

var bloon_spawn = [ '1',
					'111111111111111111111111',
					'12121212',
					'3111113111113111113',
					'22222222',
					'224222422242224222',
					]
var bloon_round_time = [0.4, 0.4, 0.4, 1.0, 0.5, 1.2]
var cur_round = 1
var many_path = false

func begin() -> void:
	#self.position -= Vector2(0, 1500)
	#var tween = create_tween()
	#tween.tween_property(self, "position", Vector2(0, 0), 1.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	self.modulate.a = 0
	var tween2 = create_tween()
	tween2.tween_property(self, "modulate:a", 1, 1.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)

func gone() -> void:
	#var tween = create_tween()
	#tween.tween_property(self, "position", Vector2(500, 0), 1.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	var tween2 = create_tween()
	tween2.tween_property(self, "modulate:a", 0, 1.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	await get_tree().create_timer(1.2).timeout
	self.queue_free()

func _ready() -> void:
	await get_tree().create_timer(2).timeout
	start_bloon()

func start_bloon():
	if (cur_round == 5):
		global.win = true
		return
	for bloon in bloon_spawn[cur_round]:
		var new_bloon = bloon_scene.instantiate()
		new_bloon.position = bloon_spawn_pos
		new_bloon.health = int(bloon)
		new_bloon.dir = bloon_dir
		#print('bloon: ', bloon)
		new_bloon.scale = Vector2(0.5, 0.5)
		bloon_store.add_child(new_bloon)
		await get_tree().create_timer(bloon_round_time[cur_round]).timeout

func _on_bloon_store_child_exiting_tree(_node: Node) -> void:
	#print(bloon_store.get_child(0).position)
	await get_tree().create_timer(0.1).timeout
	if bloon_store.get_child_count() == 0:
		cur_round += 1
		start_bloon()
