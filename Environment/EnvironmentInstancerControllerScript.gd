extends Node3D

var EnvironmentObject = preload("res://Environment/EnvironmentObjectInstancer.tscn")
var InstanceLocationRangeX = 30
var InstanceLocationRangeY = 8
var InstanceLocationRangeZ = 30
var InstanceRotationRange = rad_to_deg(30.0)
var InstanceLocation = Vector3 (0.0, 0.0, 0.0)
var InstanceRotation = Vector3 (0.0, 0.0, 0.0)
var Rand = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready():
	var Counter = 40
	
	
	while Counter != 0 :
		InstanceLocationAndRotationRandomizer()
		InstanceEnvironmentObject()
		#InstanceLocation -= Vector3(5.0, 0.0, 0.0)
		Counter -=1
		pass
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func InstanceEnvironmentObject():
	#ADD CHILD MUST BE CALLED BEFORE CALLING A FUNCTION ON IT!!!
	#CAN'T JUST BE INSTANTIATED!!!!!
	var NewEnvironmentObject = EnvironmentObject.instantiate()
	add_child(NewEnvironmentObject)
	NewEnvironmentObject.position = InstanceLocation
	NewEnvironmentObject.rotation = InstanceRotation
	pass

func InstanceLocationAndRotationRandomizer():
	var RandX = randf_range(InstanceLocationRangeX*-1, InstanceLocationRangeX)
	var RandY = randf_range(0.0, InstanceLocationRangeY)
	var RandZ = randf_range(InstanceLocationRangeZ*-1, InstanceLocationRangeZ)
	InstanceLocation = Vector3(RandX, RandY, RandZ)
	InstanceRotation = Vector3(randf_range(InstanceRotationRange*-1, InstanceRotationRange), randf_range(InstanceRotationRange*-1, InstanceRotationRange), randf_range(InstanceRotationRange*-1, InstanceRotationRange) )
	pass
