extends CharacterBody2D
@export var Seed_Pellet: PackedScene
@export var shoot_cooldown: float = 0.3

const SPEED = 400.0
const JUMP_VELOCITY = -400.0

var can_shoot: bool = true
var shoot_timer: Timer

func _ready() -> void:
	add_to_group("pellet")
	
	 
	shoot_timer = Timer.new()
	shoot_timer.one_shot = true
	shoot_timer.wait_time = shoot_cooldown
	shoot_timer.timeout.connect(_on_shoot_timer_timeout)
	add_child(shoot_timer)

func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if Input.is_action_just_pressed("seed_shoot") and can_shoot:
		can_shoot = false
		shoot_timer.start()
		
		var new_Seed_Pellet = Seed_Pellet.instantiate()
		get_parent().add_child(new_Seed_Pellet)
		new_Seed_Pellet.global_position = global_position

	move_and_slide()

func _on_shoot_timer_timeout() -> void:
	can_shoot = true
