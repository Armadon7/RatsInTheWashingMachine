extends Node3D
var FoodObjectFileLocation = "res://Assets/KenneyFood/OBJ format/"
var EnvironmentObjectFileLocation = "res://Assets/EverythingFurnishingsFromBlend/"
var ArrayFoodObjects = []
var ArrayEnvironmentObjects = []

var DictOfObjectArray = {"Food" : ArrayFoodObjects, "Environment" : ArrayEnvironmentObjects}

# Called when the node enters the scene tree for the first time.
func _ready():
	
	ObjectArrayMaker(FoodObjectFileLocation, ArrayFoodObjects)
	ObjectArrayMaker(EnvironmentObjectFileLocation, ArrayEnvironmentObjects)
	
	pass # Replace with function body.

func GetRandomObjectMesh(TypeOfObject):
	
	var ArrayToPullFrom = DictOfObjectArray[TypeOfObject]
	return ArrayToPullFrom.pop_back()
	pass
	

# Gets the files folder location, loops through the files, checks to see if their obj files then
#adds them to the array and then shuffles them up
func ObjectArrayMaker(ObjectFileLocation, ArrayObjectName):
	
	#ObjectFileName must be called with the .get_next() AFTER it the .list_dir_begin() so that
	#it'll actually return a file
	
	var RunningDir = DirAccess.open(ObjectFileLocation)
	RunningDir.list_dir_begin()
	var ObjectFileName = RunningDir.get_next()
	
	while ObjectFileName != "":
		#Identifies files that have usable content
		if ".import" in ObjectFileName:
			#print("if skip names ", ObjectFileLocation, "   ", ObjectFileName)
			pass
		elif ".mtl" in ObjectFileName:
			#print("if skip names ", ObjectFileLocation, "   ", ObjectFileName)
			pass
		else:
#		if ".obj" or ".glb" in ObjectFileName: # && ".import" not in ObjectFileName :
			ArrayObjectName.append(ObjectFileLocation + ObjectFileName)
			#print("else keep names ", ObjectFileLocation, "   ", ObjectFileName)
			pass
		ObjectFileName = RunningDir.get_next()
		pass
	ArrayObjectName.shuffle()
	
	pass
