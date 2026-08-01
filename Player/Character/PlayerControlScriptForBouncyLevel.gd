extends CharacterBody3D

const Rotation_Mult_Amount = -5

const SPEED = 10.0
const JUMP_VELOCITY = 18
const DOUBLE_JUMP_VELOCITY = 26

var CanSecondJump = true 
var GravityCenter = Vector3 (0.0,-1.0,0.0)

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var MoveTowards = global_position.direction_to(GravityCenter)

func _ready():
	motion_mode = CharacterBody3D.MOTION_MODE_FLOATING
	pass # Replace with function body.

func _physics_process(delta):
	
	##########################################################3
	#IS SOMETHING NOT WORKING?!?!?!?!
	#CHECK AND SEE IF RAT1 MOTION MODE IS SET CORRECTLY FOR
	#THE SCRIPT IT'S ON
	##########################################################
	
	
	#gets the tangent that's underfoot so that the player allignns to what they're standing on
	var CollisionNormal = $RayCast3D.get_collision_normal()
	#does the math for it, stolen from kids can code tank example
	var RotationInfo = align_with_y(global_transform, CollisionNormal)
	#Rotates the character to look like they're on the object
	global_transform = global_transform.interpolate_with(RotationInfo, 0.2).orthonormalized()
	
	
	#Figures out the direction of gravity as per the center of the object
	MoveTowards = global_position.direction_to(GravityCenter)
	#sets the gravity vector with intensity
	var FallTowardsBody = MoveTowards * gravity
	
	
	#Rotates the character to look like they're on the object
	global_transform = global_transform.interpolate_with(RotationInfo, 0.2).orthonormalized()

	# Add the gravity.
	
	#character is in free flight mode, so it thinks that all collisions with objects are wall not floor, ceiling etc.
	if not is_on_wall():
		velocity += FallTowardsBody * delta
		
	# Handle Jump.
	if Input.is_action_just_pressed("ui_accept") and (is_on_floor() or is_on_wall()):

		velocity = JUMP_VELOCITY * FallTowardsBody *-1
		CanSecondJump = true
		print("First Jump Velocity ", velocity)
		$JumpSoundAudioStreamPlayer3D.play()
	elif  Input.is_action_just_pressed("ui_accept") and !is_on_floor() and CanSecondJump:
		velocity = DOUBLE_JUMP_VELOCITY * FallTowardsBody * -1
		print("Double Jump Velocity ", velocity)
		$JumpSoundAudioStreamPlayer3D.play()
		CanSecondJump = false
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	var RotAmount = input_dir.x * Rotation_Mult_Amount * delta 
	#The key was adding the rotation bit and seperating the general if statment in to 
	#x and y depending ifs
	if input_dir.x && get_wall_normal().y > 0:
		rotation += Vector3(0, RotAmount, 0)
	if input_dir.x && get_wall_normal().y <= 0:
		rotation -= Vector3(0, RotAmount, 0)
	
	if input_dir.y:
		velocity.x = (direction.x * SPEED) + FallTowardsBody.x
		velocity.z = (direction.z * SPEED) + FallTowardsBody.z
		velocity.y = (direction.y * SPEED) + FallTowardsBody.y
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED) + FallTowardsBody.x
		velocity.z = move_toward(velocity.z, 0, SPEED) + FallTowardsBody.z
		velocity.y = move_toward(velocity.y, 0, SPEED) + FallTowardsBody.y

	move_and_slide()
	

func align_with_y(RotationInfo, new_y):
	RotationInfo.basis.y = new_y
	RotationInfo.basis.x = -RotationInfo.basis.z.cross(new_y)
	RotationInfo.basis = RotationInfo.basis.orthonormalized()
	return RotationInfo

