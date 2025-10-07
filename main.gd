extends Node

var hams = preload("res://hamster.tscn")
#var cat = preload("res://cat.tscn")

func _ready():
	var margin = 200
	#var y_range = range(0+margin, 648-margin)
	#var x_range = range(0+margin, 1152-margin)
	
	for i in range(10):
		var y_coord = randi_range(0+margin, 648-margin)
		var x_coord = randi_range(0+margin, 1152-margin)
		var hams_instance = hams.instantiate()
		hams_instance.global_position = Vector2(x_coord, y_coord)
		self.add_child(hams_instance)

	#for i in range(5):
		#var y_coord = randi_range(0+margin, 648-margin)
		#var x_coord = randi_range(0+margin, 1152-margin)
		#var cat_istance = cat.instantiate()
		#cat_istance.global_position = Vector2(x_coord, y_coord)
		#self.add_child(cat_istance)
