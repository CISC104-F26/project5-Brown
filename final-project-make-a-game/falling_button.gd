extends Area2D
var move_speed = 300

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("falling")
	area_entered.connect(_on_contact)
	body_entered.connect(_on_contact)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position=position+Vector2(0,1)*move_speed*delta
	pass

func _on_contact(other: Node) -> void:
	if other.is_in_group("falling"):
		return
	
	if other.is_in_group("floor"):
		other.missed_quarters += 1
		var remaining_health = 3 - other.missed_quarters
		get_tree().call_group("heart", "update_hearts", remaining_health)
		
		if remaining_health <= 0:
			get_tree().change_scene_to_file("res://control.tscn")
	elif other.is_in_group("pellet"):
		Global.quarters_hit += 1
		print("Quarters hit: ", Global.quarters_hit)
	
	queue_free()
