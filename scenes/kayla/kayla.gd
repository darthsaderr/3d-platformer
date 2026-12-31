extends CharacterBody3D
class_name Player

signal health_changed

@onready var camera_pivot: Node3D = $CameraPivot
@onready var animation_tree: AnimationTree = $AnimationTree

@export var SPEED = 5.5
@export var fall_multiplier := 2.5
@export var jump_height := 1.0
var mouse_motion := Vector2.ZERO
var stars := 0  # stars and hearts used by hud functions
var hearts := 0
var max_health := 3
var current_health: int = max_health
var state_machine
var walk_blend = "parameters/Walkspace/blend_position"
var anim_speed = 6.0
var jumping := false


func _ready() -> void:
	Globals.player = self
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	state_machine = animation_tree.get("parameters/playback")
	spawn()


func _physics_process(delta: float) -> void:
	handle_camera_rotation()

	# Add the gravity.
	if not is_on_floor():
		if velocity.y >= 0:
			velocity += get_gravity() * delta
		else:
			jumping = true
			velocity += get_gravity() * delta * fall_multiplier

	# only land if jumping and not when spawning
	if is_on_floor() and jumping and state_machine.get_current_node() == "Player_Jump_Idle":
		state_machine.travel("Player_Jump_Land")
		jumping = false

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		state_machine.start("Player_Jump_Start")
		velocity.y = sqrt(jump_height * 2.0 * -get_gravity().y)

	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("right", "left", "back", "forward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if direction:
		animation_tree[walk_blend] = move_toward(animation_tree[walk_blend], 1.0, delta * anim_speed)  # run
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		animation_tree[walk_blend] = move_toward(animation_tree[walk_blend], -1.0, delta * anim_speed)  # idle
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		mouse_motion = -event.relative * 0.001
	if event.is_action("ui_cancel"):  # esc key
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event.is_action("enter"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func handle_camera_rotation() -> void:
	rotate_y(mouse_motion.x)
	camera_pivot.rotate_x(-mouse_motion.y)
	camera_pivot.rotation_degrees.x = clampf(
		camera_pivot.rotation_degrees.x,
		-90.0,
		90.0
	)
	mouse_motion = Vector2.ZERO


func spawn() -> void:
	state_machine.travel("Player_Spawn_Ground")


func take_damage() -> void:
	current_health -= 1
	if current_health <= 0:
		get_tree().reload_current_scene()
	health_changed.emit()


func heal() -> void:
	if current_health < 3:
		current_health += 1
		health_changed.emit()
