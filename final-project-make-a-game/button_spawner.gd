extends Node2D
@export var obstacle:PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_spawner_timer_timeout() -> void:
	var new_obstacle = obstacle.instantiate()
	add_child(new_obstacle)
	pass # Replace with function body.
