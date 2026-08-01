extends Node3D
var FoodObjectFileLocation = "res://Assets/KenneyFood/OBJ format/"
var ArrayFoodObjects = []

var DictOfObjectArray = {"Food" : ArrayFoodObjects}

# Called when the node enters the scene tree for the first time.
func _ready():
	
	ObjectArrayMaker(FoodObjectFileLocation, ArrayFoodObjects)
	pass # Replace with function body.

func GetRandomObject(TypeOfObject):
	
	var ArrayToPullFrom = DictOfObjectArray[TypeOfObject]
	return ArrayToPullFrom.pop_back()
	pass
	

# MainInstancerScriptHolderScriptGets the files folder location, loops through the files, checks to see if their obj files then
#adds them to the array and then shuffles them up
func ObjectArrayMaker(ObjectFileLocation, ArrayObjectName):
	
	#ObjectFileName must be called with the .get_next() AFTER it the .list_dir_begin() so that
	#it'll actually return a file
	
	var RunningDir = DirAccess.open(ObjectFileLocation)
	RunningDir.list_dir_begin()
	var ObjectFileName = RunningDir.get_next()
	
	while ObjectFileName != "":
		if ".obj" in ObjectFileName && ".import" not in ObjectFileName:
			ArrayObjectName.append(ObjectFileLocation + ObjectFileName)
			pass
		ObjectFileName = RunningDir.get_next()
		pass
	ArrayObjectName.shuffle()
	
	pass
