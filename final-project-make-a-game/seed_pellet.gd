extends RigidBody2D

var move_speed = 350

func _ready() -> void:
	add_to_group("pellet")
	gravity_scale = 0

func _process(delta: float) -> void:
	position += Vector2(0, -1) * move_speed * delta
	
	if global_position.y < -50:
		queue_free()
