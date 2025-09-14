extends Node2D

signal pene_changed(new_pene: int)

@export var id = 0
var dpoint = 1
var pene = 1:
	set(value):
		if pene != value:
			pene = value
			emit_signal("pene_changed", pene)
var lifetime = 1

func _ready() -> void:
	connect("pene_changed", Callable(self, "_on_pene_changed"))
	match id:
		0:
			dpoint = 1
			pene = 1
			lifetime = 0.1
		1:
			dpoint = 1
			pene = 2
			lifetime = 1

func _on_pene_changed(value:int) -> void:
	if value < 1:
		self.queue_free()

func _on_damage_area_entered(area: Area2D) -> void:
	if area.name == "hitbox":
		pene -= 1
