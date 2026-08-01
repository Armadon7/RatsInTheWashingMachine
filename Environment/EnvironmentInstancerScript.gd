extends Node3D

var EnvironmentMeshRandom


var ChildrenArray = []

# Called when the node enters the scene tree for the first time.
func _ready():
	#part of old fucntion that was used for picking up objects, left in cause
	#maybe useful in the future, but generally isn't used here as of
	#05/11/23
	ChildrenArray = self.get_children()
	
	InstanceRandomEnvironment()
	pass # Replace with function body.

func InstanceRandomEnvironment():
	#Gets a random Environment mesh path and sets up the mesh
	#IMPORTANT - This script is for when it's pulled from GLB packaged scene
	#It's how to get the mesh object from it as a child then make a trimesh
	#from it by passing it to the meshinstance and telling it to make a 
	#collision object out of it at the same location
	
	var PathForMesh = MainObjectArrayHolderScript.GetRandomObjectMesh("Environment")
	
	#should check to make sure that there's an actual useable mesh at the address
	while PathForMesh == null:
		PathForMesh = MainObjectArrayHolderScript.GetRandomObjectMesh("Environment")
		
	EnvironmentMeshRandom = load(PathForMesh)
	
	#Sticks the mesh on new 3d instance then adds it to scene
	
	var LoadGLBScene = EnvironmentMeshRandom.instantiate()
	#LoadGLBScene.scale = 
	add_child(LoadGLBScene)
	
	#Makes a new mesh object
	var NewCollisionTrimMesh = MeshInstance3D.new()
	
	#Tells the GLB scene to figure out the mesh of the first child
	var EnvironmentArrayMesh = LoadGLBScene.get_child(0).mesh
	
	#loads the child mesh in to the new mesh object
	NewCollisionTrimMesh.mesh = EnvironmentArrayMesh
	
	#puts the new mesh obect in to the scene in general
	LoadGLBScene.add_child(NewCollisionTrimMesh)
	
	#actually makes the mesh and makes it collidable
	NewCollisionTrimMesh.create_trimesh_collision()
	
#	#makes the mesh bigger and tilts it a tiny bit
#	LoadedMesh.scale = AmountToScaleMesh
#	LoadedMesh.rotate_x(.3)
	pass

#Made before the mesh was added so the mesh will stay and everyone else will be tossed out
func FreeChildren():
	for child in ChildrenArray:
		child.queue_free()	
	pass
