extends Node

var TextPopUp = preload("res://TextPopUps/WordRat.tscn")
var SecondsTillTextFreed = 3.0
var ChildToFree
var TextToPassAlong = ""
var NewTextLoction = Vector3(0.0, 2.0, 0.0)
var TypeOfWord = ""

var CurrentlyHeldItems = []

@onready var Parent = get_parent()

#These onready are from before I learned / remembered singletons!
#@onready var WordBank = $"../WordBankController"
#@onready var PoetryAdder = $"../PoetryAppenderSaver"

# Called when the node enters the scene tree for the first time.
func _ready():
	# _InstanceTextPopUp("Pants")
	
	TypeOfWord = "Adjective"
	pass # Replace with function body.

func _InstanceTextPopUp(TextToPassAlong):
	var NewTextPopUp = TextPopUp.instantiate()
	NewTextPopUp.translate(NewTextLoction)
	add_child(NewTextPopUp)
	NewTextPopUp.ChangeDisplay(TextToPassAlong)
	pass
	
func _AddTextToPoem(TextToPassAlong):
	PoetryAppenderSaverLoader._AddTextToPoetry(TextToPassAlong)
	pass

func _on_area_3d_body_entered(body: Node) -> void:
	
	
	#Makes sure the object isn't the parent, and is a pickable object
	#then takes off everything but the holder and the random mesh of the object
	#and reparents it to the rat so that it'll scoot around with him
	#also adds it to the picked up objects group so they can be manipulated
	#in bulk later
	if body != Parent && "PartOfSpeech" in body.get_parent() :
		
		var PickedUpItem = body.get_parent()
		TypeOfWord = PickedUpItem.PartOfSpeech
		
		###########################
		#Makes the TextPopup happen - moved down here so that it only goes off
		#for objects and not everything that has a collision shape
		var TextToPassAlong = WordBankController.GetRandomWord(TypeOfWord)
		_InstanceTextPopUp(TextToPassAlong)
		_AddTextToPoem(TextToPassAlong)
		#######################################################
		
		PickedUpItem.FreeChildren()
		PickedUpItem.reparent(Parent)
		CurrentlyHeldItems.append(PickedUpItem)
		PickedUpItem.add_to_group("PickedUpItems")
		print(CurrentlyHeldItems)
		#Kept to show how to get the group node array
		#print(get_tree().get_nodes_in_group("PickedUpItems"))
		pass

	if body != Parent && "Home" in body.get_parent() :
		print("Ding!")
		var Home = body.get_parent()
		for Items in CurrentlyHeldItems:
			Items.reparent(Home)
		CurrentlyHeldItems.clear()
		pass
	pass # Replace with function body.
