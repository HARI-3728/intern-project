extends CharacterBody2D

@onready var target: CharacterBody2D = $"../Player"
var speed:=100
@warning_ignore("unused_parameter")

func _physics_process(delta: float) -> void:
	if not is_instance_valid(target):
		return

	var direction := target.global_position.x - global_position.x
	if abs(direction) > 80:
		velocity.x = sign(direction) * speed
	else:
		velocity.x = 0

	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()
