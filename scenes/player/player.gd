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


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	state_machine = animation_tree.get("parameters/playback")
	state_machine.set("parameters/Walkspace/blend_position", -1.0)
	state_machine.travel("Player_Spawn_Ground")


func _physics_process(delta: float) -> void:
	handle_camera_rotation()

	# Add the gravity.
	if not is_on_floor():
		if velocity.y >= 0:
			velocity += get_gravity() * delta
		else:
			velocity += get_gravity() * delta * fall_multiplier

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("right", "left", "back", "forward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		state_machine.set("parameters/Walkspace/blend_position", 1.0)  # run
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		state_machine.set("parameters/Walkspace/blend_position", -1.0)  # idle
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		mouse_motion = -event.relative * 0.001
	if event.is_action("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func handle_camera_rotation() -> void:
	rotate_y(mouse_motion.x)
	camera_pivot.rotate_x(mouse_motion.y)
	camera_pivot.rotation_degrees.x = clampf(
		camera_pivot.rotation_degrees.x,
		-90.0,
		90.0
	)
	mouse_motion = Vector2.ZERO
