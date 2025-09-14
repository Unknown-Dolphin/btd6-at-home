extends Node2D

var dir = Vector2(1, 0)
var speed = 100
var health = 0:
	set(value):
		if health != value:
			health = value
			_on_health_changed(health)

func _on_health_changed(new_value: int) -> void:
	#print("print:", new_value)
	match new_value:
		3:
			self.modulate = Color(0.5, 1, 0.5, 1)
			speed = 200
		2:
			self.modulate = Color(0.5, 0.5, 1, 1)
			speed = 150
		1:
			self.modulate = Color(1, 0.5, 0.5, 1)
			speed = 100
		0:
			self.queue_free()

func _ready() -> void:
	
	pass

func _physics_process(delta: float) -> void:
	#print()
	self.position += dir * speed * delta * global.game_speed

func _on_hitbox_area_entered(area: Area2D) -> void:
	#print("out")
	if area.name.begins_with('e'):
		#print("in")
		var parts = area.name.replace("e", "").replace("_", ".").replace("n", ",").split(",")
		dir = Vector2(float(parts[0]), float(parts[1]))
		return
	if area.name.begins_with('d'):
		health = 0
