extends Node3D

@onready var ParentOverall = self.get_parent()
var HighLightGetter = MeshInstance3D.new() #preload("res://Environment/highlighterMesh.tscn")

#Holds the node that actually has acessable size
var ShapedNode

#Holds the base dimensions for scaling
var AABBShape

#Defines how much larger than the collision shape the highliter should be
var HowMuchLargerThanShape = 1.1

#Sets Color for highlighter
var ColForHighLighter = {"Noun" : Color("PURPLE"), "Verb" : Color("ORANGE"), "Adverb" : Color ("AQUAMARINE"), "Adjective": Color ("PINK")}

var ColorHolder

# Called when the node enters the scene tree for the first time.
func _ready():
#	ShapedNode = ParentOverall.find_child("*Shape*")
#	AABBShape = ShapedNode.shape.size
	pass # Replace with function body.

func HighLightMaker(PartOfSpeech):
	
	var HighLighter = HighLightGetter
	add_child(HighLighter)
	HighLighter.position.y += .25
	HighLighter.mesh = BoxMesh.new()
	HighLighter.mesh.material = StandardMaterial3D.new()
	
	ColorHolder = ColForHighLighter[PartOfSpeech]
	HighLighter.mesh.material.set_transparency(1)
	HighLighter.mesh.material.albedo_color = ColorHolder
	HighLighter.mesh.material.albedo_color.a = .5
	
	pass
