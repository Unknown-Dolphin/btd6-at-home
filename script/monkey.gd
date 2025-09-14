extends Node2D

@onready var sprite = $monkey_sprite

var splash = preload("res://scene/splash.tscn")

var id = 0
var not_place_yet = true

var damage_scene = preload("res://scene/sauda_damage.tscn")

func _ready() -> void:
	match id:
		0:
			sprite.texture = load("res://sprite/btd6_hero.png")
		1:
			sprite.texture = load("res://sprite/btd6_dart.png")

func _physics_process(delta: float) -> void:
	pass
	#if not_place_yet:
		#position = get_local_mouse_position()
	#if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and not_place_yet:
		#not_place_yet = false
		#var new_splash = splash.instantiate()
		#new_splash.position = position
		#new_splash.get_child(0).emitting = true
		#add_child(new_splash)
		

func _on_sense_area_entered(area: Area2D) -> void:
	if area.name == "hitbox":
		#var new_damage = damage_scene.instantiate()
		#add_child(new_damage)
		pass
