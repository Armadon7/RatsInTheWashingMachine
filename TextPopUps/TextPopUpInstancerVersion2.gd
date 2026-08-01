extends Node

var TextPopUp = preload("res://TextPopUps/WordRat.tscn")
var SecondsTillTextFreed = 3.0
var ChildToFree
var TextToPassAlong = ""
var NewTextLoction = Vector3(0.0, 2.0, 0.0)
var TypeOfWord = ""
var DictonaryOfNewText = {}
var PickedUpItem

var CurrentlyHeldItems = []
var PreviouslyHeldItem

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
	DictonaryOfNewText[PickedUpItem] = TextToPassAlong
	pass
	
func _AddTextToPoem(TextToPassAlong):
	PoetryAppenderSaverLoader._AddTextToPoetry(TextToPassAlong)
	pass

func _AddItemToHeldArray():
	###Needs the check otherwise it just adds two a nanosecond apart
	if PreviouslyHeldItem != PickedUpItem:
		CurrentlyHeldItems.append(PickedUpItem)
		PreviouslyHeldItem = PickedUpItem
		pass
	pass
	
###!!!!!!!!!IMPORTANT!!! - This signal seems to operate twice simultainusly
####!!!    Make sure your add checkers to see if something is already happening!!!
#####!!!   See AddItemToHeldArray() as example
func _on_area_3d_body_entered(body: Node) -> void:
	
	
	#Makes sure the object isn't the parent, and is a pickable object
	#then turns off everything but the holder and the random mesh of the object
	#and reparents it to the rat so that it'll scoot around with him
	#also adds it to the picked up objects group so they can be manipulated
	#in bulk later
	if body != Parent && "PartOfSpeech" in body.get_parent() :
		
		PickedUpItem = body.get_parent()
		TypeOfWord = PickedUpItem.PartOfSpeech
		var TextToPassAlong
		
		#Checks to see if the picked up object is a new one, or an old one
		#Pick up of old object is untested as of 05/09/23 may need
		#tweeking as game evolves
		if DictonaryOfNewText.has(PickedUpItem) == false:
			TextToPassAlong = WordBankController.GetRandomWord(TypeOfWord)
			pass
		else:
			TextToPassAlong = DictonaryOfNewText[PickedUpItem]
			pass
		
		###########################
		#Makes the TextPopup happen - moved down here so that it only goes off
		#for objects and not everything that has a collision shape
		
		_InstanceTextPopUp(TextToPassAlong)
		#######################################################
		
		#Called sepertly because otherwise it seems to double add an object
		_AddItemToHeldArray()
		
		#Turns off the physics / colider for the object
		#and makes the highligher invisiable
		PickedUpItem.ObjectPickedUp()
		
		PickedUpItem.reparent(Parent)
		PickedUpItem.add_to_group("PickedUpItems")
		$"../PickUpItemSoundAudioStreamPlayer3D".play()
		#Kept to show how to get the group node array
		#print(get_tree().get_nodes_in_group("PickedUpItems"))
		pass
	
	#If the rat hits a "Home" object the objects they've collected 
	#get reparented over to it to be added to the item stash pile 
	#and the words they represent are added to the poem .txt file
	if body != Parent && "Home" in body.get_parent():
		var Home = body.get_parent()
		if CurrentlyHeldItems.size() > 0:
			_InstanceTextPopUp("Collection Increased!")
			pass
		for Items in CurrentlyHeldItems:
			TextToPassAlong = DictonaryOfNewText[Items]
			_AddTextToPoem(TextToPassAlong)
			Items.reparent(Home)
		CurrentlyHeldItems.clear()
		
		pass
	pass
