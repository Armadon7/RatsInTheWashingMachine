extends CharacterBody3D

const Rotation_Mult_Amount = -5

const SPEED = 10.0
const JUMP_VELOCITY = 4.5
const DOUBLE_JUMP_VELOCITY = 9

var CanSecondJump = true 
var GravityCenter = Vector3 (0.0,-1.0,0.0)

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")


func _physics_process(delta):
	
	var CollisionNormal = $RayCast3D.get_collision_normal()
	var RotationInfo = align_with_y(global_transform, CollisionNormal)
	global_transform = global_transform.interpolate_with(RotationInfo, 0.2).orthonormalized()
	# Add the gravity.
	
	velocity += GravityCenter * transform.basis * gravity
	print("Gravity Center ", GravityCenter, "Gravity Center * Transform Basis ", GravityCenter * transform.basis)
	
#	if not is_on_floor():
#		var MoveTowards = global_position.direction_to(GravityCenter).normalized()
#		var FallTowardsBody = MoveTowards * gravity * delta
#		velocity += GravityCenter * transform.basis * gravity
#		print("Gravity Center ", GravityCenter, "Gravity Center * Transform Basis ", GravityCenter * transform.basis)
		
	# Handle Jump
	if Input.is_action_just_pressed("ui_accept") and (is_on_floor() or is_on_wall()):
		velocity.y = JUMP_VELOCITY
		CanSecondJump = true
		$JumpSoundAudioStreamPlayer3D.play()
	elif  Input.is_action_just_pressed("ui_accept") and !is_on_floor() and CanSecondJump:
		velocity.y = DOUBLE_JUMP_VELOCITY
		$JumpSoundAudioStreamPlayer3D.play()
		CanSecondJump = false
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	var RotAmount = input_dir.x * Rotation_Mult_Amount * delta 
	#The key was adding the rotation bit and seperating the general if statment in to 
	#x and y depending ifs
	if input_dir.x:
		rotation += Vector3(0, RotAmount, 0) * transform.basis
		#rotate_y(RotAmount)
	if input_dir.y:
		velocity.x = (direction.x * SPEED) # + FallTowardsBody.x
		velocity.z = (direction.z * SPEED) # + FallTowardsBody.z
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED) # + FallTowardsBody.x
		velocity.z = move_toward(velocity.z, 0, SPEED) # + FallTowardsBody.z

	
	move_and_slide()


func align_with_y(RotationInfo, new_y):
	RotationInfo.basis.y = new_y
	RotationInfo.basis.x = -RotationInfo.basis.z.cross(new_y)
	RotationInfo.basis = RotationInfo.basis.orthonormalized()
	return RotationInfo

func _on_area_3d_area_entered(area):
	pass # Replace with function body.
