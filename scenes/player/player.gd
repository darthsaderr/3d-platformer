extends CharacterBody3D
class_name Player

@onready var camera_pivot: Node3D = $CameraPivot
@onready var animation_tree: AnimationTree = $AnimationTree

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var fall_multiplier := 2.5
var mouse_motion := Vector2.ZERO
var coins := 0
var state_machine
var walk_blend = "parameters/Walkspace/blend_position"
var anim_speed = 6.0
var jumping := false


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	state_machine = animation_tree.get("parameters/playback")
	state_machine.travel("Player_Spawn_Ground")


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
		velocity.y = JUMP_VELOCITY
		state_machine.travel("Player_Jump_Start")

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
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
	if event.is_action("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event.is_action("enter"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func handle_camera_rotation() -> void:
	rotate_y(mouse_motion.x)
	camera_pivot.rotate_x(mouse_motion.y)
	camera_pivot.rotation_degrees.x = clampf(
		camera_pivot.rotation_degrees.x,
		-90.0,
		90.0
	)
	mouse_motion = Vector2.ZERO
