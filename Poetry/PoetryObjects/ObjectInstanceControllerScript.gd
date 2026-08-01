extends Node3D

var Food = preload("res://Poetry/PoetryObjects/FoodInstancer.tscn")
var InstanceLocation = Vector3 (0,0,0)
var InstanceLocationRangeX = 30
var InstanceLocationRangeY = 8
var InstanceLocationRangeZ = 30
var PartOfSpeech
var PartOfSpeechArray = ["Noun", "Verb", "Adverb", "Adjective"]
var Rand = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready():
	var Counter = 30
	
	PartOfSpeech = "Verb"
	
	while Counter != 0 :
		InstanceLocationRandomizer()
		InstanceFood(PartOfSpeech)
		Counter -=1
		pass
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func InstanceFood(PartOfSpeech):
	#ADD CHILD MUST BE CALLED BEFORE CALLING A FUNCTION ON IT!!!
	#CAN'T JUST BE INSTANTIATED!!!!!
	PartOfSpeechFunction()
	var NewFood = Food.instantiate()
	add_child(NewFood)
	NewFood.position = InstanceLocation
	NewFood.SetPartOfSpeach(PartOfSpeech)
	
	pass

func PartOfSpeechFunction():
	PartOfSpeech = PartOfSpeechArray[Rand.randi_range(0,3)]
	
	pass

func InstanceLocationRandomizer():
	var RandX = randf_range(InstanceLocationRangeX*-1, InstanceLocationRangeX)
	var RandY = randf_range(0.0, InstanceLocationRangeY)
	var RandZ = randf_range(InstanceLocationRangeZ*-1, InstanceLocationRangeZ)
	InstanceLocation = Vector3(RandX, RandY, RandZ)

	pass
