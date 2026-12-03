extends CharacterBody2D

var moves:=Gobal.move
const SPEED = 300.0
var last:=0
var has_last:=false

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	var direction := Input.get_axis("move_left","move_right")
	velocity.x = direction * SPEED
	if Input.is_action_pressed("ui_accept") and is_on_floor():
		velocity.y=-SPEED-100

	move_and_slide()

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		var key = event.keycode - 4194319
		
		if key in Gobal.In:
			moves.append(key)
			GoSignal.Yes=true
