extends Node3D

var FoodMeshRandom
var PartOfSpeech = ""

var tween
var NumberofRadiansToRotate = Vector3 (0,1000,0)
var LengthOfTimeForRotation = 1000.0 
var AmountToScaleMesh = Vector3 (1.5, 1.5, 1.5)
var ChildrenArray = []

@onready var HighLighter = $HighlighterController

# Called when the node enters the scene tree for the first time.
func _ready():
	tween = create_tween().set_loops()
	ChildrenArray = self.get_children()
	InstanceRandomFood()
	
	#Should be called by controller instancing the food object to set the type of speech and word
	#it'll make etc.
	#SetPartOfSpeach("Noun")
	pass # Replace with function body.

func InstanceRandomFood():
	#Gets a random food mesh path and sets up the mesh
	var PathForMesh = MainObjectArrayHolderScript.GetRandomObjectMesh("Food")
	FoodMeshRandom = load(PathForMesh)
#	print(FoodMeshRandom)
	#Sticks the mesh on new 3d instance then adds it to scene
	var LoadedMesh = MeshInstance3D.new()
	LoadedMesh.mesh = FoodMeshRandom
	add_child(LoadedMesh)
	
	#makes the mesh bigger and tilts it a tiny bit
	LoadedMesh.scale = AmountToScaleMesh
	LoadedMesh.rotate_x(.3)
	#rotates the food to make it puuurdy!
	tween.tween_property(LoadedMesh, "rotation", NumberofRadiansToRotate, LengthOfTimeForRotation)
	
	pass

func SetPartOfSpeach (POS):
	PartOfSpeech = POS
	HighLighter.HighLightMaker(PartOfSpeech)
	pass

#Made before the mesh was added so the mesh will stay and everyone else will be tossed out
func FreeChildren():
	for child in ChildrenArray:
		child.queue_free()	
	pass
	
#Turns off the physics / colider for the object
#and makes the highligher invisiable
func ObjectPickedUp():
	HighLighter.visible = false
	for child in ChildrenArray:
		#process mode 4 just turns off the physics
		#process mode 0 turns them back on to regular
		child.set_process_mode(4)
	pass
