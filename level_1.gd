extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("pressed",Callable(self,"_on_button_pressed")) # Replace with function body.
	var simple_history_enabled = true
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _on_button_pressed() -> void:
	print(Dialogic.VAR.point)
	Dialogic.start("timeline1_cinta")
	#get_tree().change_scene_to_file("res://DialogueScene.tscn")
