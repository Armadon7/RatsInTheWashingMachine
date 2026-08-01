extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready():
	
	self.get_node()
	
	var mainNode:Node = self.get_state().get_node_instance(0).instance()  
#Get an instance of the node at index 0 (the Main node) of the PackedScene, using it's SceneState as an intermediary

	for child in mainNode.get_children():#Iterate trough the children  
		print(child.get_name())
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
