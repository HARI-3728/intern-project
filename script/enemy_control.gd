extends Control

@onready var control: Control = $"."
@onready var enemy: CharacterBody2D = $".."
@onready var notifier: VisibleOnScreenNotifier2D = $"../VisibleOnScreenNotifier2D"

var move=Gobal.move
var matchs=false
var icons=Gobal.icons
var en_move:=[
	randi_range(0, 3),
	randi_range(0, 3),
	randi_range(0, 3),
	randi_range(0, 3)
]
var previous=Vector2.ZERO

func _ready() -> void:
	for i in en_move:
		var image=TextureRect.new()
		image.texture=icons[i]
		image.position=previous
		image.scale=Vector2(0.15,0.15)
		previous+=Vector2(40,0)
		control.add_child(image)

func _physics_process(delta: float) -> void:
	if GoSignal.Yes and notifier.is_on_screen():
		_check()

func _check():
	if not is_instance_valid(enemy):
		return
	if move.size()<1:
		return
	if move[-1]==en_move[0]:
		en_move.remove_at(0)
		get_child(0).queue_free()
	if en_move.is_empty():
		enemy.queue_free()
	GoSignal.Yes=false
