extends Node2D
class_name HealthComponent

@export var max_health := 100
@export var health = 100

func _ready():
	health = max_health

func damage(value: float):
	health -= value
	#update_health_bar()
	if health <= 0:
		get_parent().queue_free()

#func update_health_bar():
	#$ProgressBar.set_value(health)
