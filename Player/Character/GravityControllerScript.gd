extends Node3D

@onready var ControllerParent =  $".."

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_area_3d_area_entered(area):
	if "gravity" in area and area.gravity_space_override != 0:
		print("area entered ", area, " ", area.gravity_space_override )
		print("Bools were true")
		ControllerParent.gravity = area.gravity
		print(area.global_position)
		ControllerParent.GravityCenter = area.global_position
		
	pass # Replace with function body.
