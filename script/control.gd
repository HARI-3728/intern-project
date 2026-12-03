extends Control

@onready var control: Control = $"."

var value :=Gobal.move
var icons=Gobal.icons
var per:=Vector2.ZERO
var pre:=0

func _physics_process(delta: float) -> void:
	if GoSignal.has_changed or GoSignal.yes:
		if GoSignal.yes:
			value.clear()
		for child in control.get_children():
			child.queue_free()
		per=Vector2.ZERO
		pre=0
		GoSignal.has_changed=false
		GoSignal.yes=false
	_create()
	
func _create():
	while pre<value.size():
		var i=value[pre]
		var image = TextureRect.new()

		image.texture = icons[i]
		image.position=per
		image.scale=Vector2(0.40,0.40)

		control.add_child(image)

		per+=Vector2(100,0)
		pre+=1
	
