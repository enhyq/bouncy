extends RigidBody2D
class_name RigidBodyComponent

@export var health_component : HealthComponent
@export var animated_sprite : AnimatedSprite2D
@export var collision_polygon : CollisionPolygon2D

var velocity = Vector2(randi_range(-100,100), randi_range(-100,100))
var const_torque = randi_range(500, 2000)
var bounce = 10
var default_gravity_scale = 0

var transform_scale = Vector2(0.5, 0.5)

# contact monitor
# max contacts reported

func _ready():
	#seed(99)
	self.linear_velocity = velocity
	self.constant_torque = const_torque
	self.bounce = bounce
	self.gravity_scale = default_gravity_scale
	
	animated_sprite.scale = transform_scale
	collision_polygon.scale = transform_scale

func damage(value: float):
	if health_component:
		health_component.damage(value)

func _on_body_entered(body):
	if body is RigidBodyComponent:
		if body.get_groups() in self.get_groups():
			print(body.get_groups(), ' : ', self.get_groups())
			body.damage(10)
