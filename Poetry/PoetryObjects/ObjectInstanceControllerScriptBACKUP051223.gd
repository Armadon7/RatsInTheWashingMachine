extends Node3D

var Food = preload("res://Poetry/PoetryObjects/FoodInstancer.tscn")
var InstanceLocation = Vector3 (0,0,0)
var PartOfSpeech
# Called when the node enters the scene tree for the first time.
func _ready():
	var Counter = 4
	
	PartOfSpeech = "Verb"
	
	while Counter != 0 :
		InstanceFood(PartOfSpeech)
		InstanceLocation -= Vector3(2.0, 0.0, 0.0)
		Counter -=1
		pass
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func InstanceFood(PartOfSpeech):
	#ADD CHILD MUST BE CALLED BEFORE CALLING A FUNCTION ON IT!!!
	#CAN'T JUST BE INSTANTIATED!!!!!
	var NewFood = Food.instantiate()
	add_child(NewFood)
	NewFood.position = InstanceLocation
	NewFood.SetPartOfSpeach(PartOfSpeech)
	
	pass
