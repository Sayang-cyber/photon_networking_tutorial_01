extends CharacterBody3D

#Resources
@onready var replicator : FusionSharedReplicator = $FusionSharedReplicator
@onready var camera_3d : Camera3D = $Camera3D

#Variables
const sens = 2
const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var camera_initial_rotation : Vector3

func _input(event):
	if not replicator.has_authority(): return
	if event is InputEventMouseMotion:
		var mouse_motion : Vector2 = event.relative * sens
		rotate_y(deg_to_rad(-mouse_motion.x))
		camera_3d.rotate_x(deg_to_rad(-mouse_motion.y))
		
		camera_3d.rotation.y = camera_initial_rotation.y
		camera_3d.rotation.z = camera_initial_rotation.z

func _ready():
	if not replicator.has_authority(): return
	camera_3d.current = true
	camera_initial_rotation = camera_3d.rotation

func _physics_process(delta):
	if not replicator.has_authority(): return
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir = Input.get_vector("left", "right", "up", "down")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
