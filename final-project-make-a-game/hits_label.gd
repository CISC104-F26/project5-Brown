
extends Label

func _ready() -> void:
	text = "Objects Hit: " + str(Global.quarters_hit)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
