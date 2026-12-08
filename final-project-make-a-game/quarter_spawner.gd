extends Node2D

@export var fallingquarterscene: PackedScene
@export var fallingbuttonscene: PackedScene
@export var spawn_interval: float = 1.0
@export var button_spawn_interval: float = 3.0

var button_timer: Timer
var button_spawner_started: bool = false

func _ready() -> void:
	var timer = Timer.new()
	add_child(timer)
	timer.wait_time = spawn_interval
	timer.timeout.connect(spawn_quarter)
	timer.start()
	
	button_timer = Timer.new()
	add_child(button_timer)
	button_timer.wait_time = button_spawn_interval
	button_timer.timeout.connect(spawn_button)

func _process(_delta: float) -> void:
	if not button_spawner_started and Global.quarters_hit >= 10:
		button_spawner_started = true
		button_timer.start()

func spawn_quarter() -> void:
	spawn_object(fallingquarterscene)

func spawn_button() -> void:
	spawn_object(fallingbuttonscene)

func spawn_object(scene: PackedScene) -> void:
	if scene == null:
		return
	var obj = scene.instantiate()
	get_parent().add_child(obj)
	
	var screen_width = get_viewport_rect().size.x
	var random_x = randf_range(50, screen_width - 50)
	obj.global_position = Vector2(random_x, -20)

func _on_contact(other: Node) -> void:
	if other.is_in_group("falling"):
		return 
	
	if other.is_in_group("floor"):
		other.missed_quarters += 1
		if other.missed_quarters >= 3:
			get_tree().change_scene_to_file("res://control.tscn")
	elif other.is_in_group("pellet"):
		Global.quarters_hit += 1
		print("Quarters hit: ", Global.quarters_hit)
	
	queue_free()
