extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("pressed",Callable(self,"_on_button_pressed")) # Replace with function body.
	_update_button_state()
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _update_button_state() -> void:
	if Dialogic.VAR.point < 3:
		self.disabled = true
	else:
		self.disabled = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	_update_button_state()

func _on_button_pressed() -> void:
	print(Dialogic.VAR.point)
	Dialogic.start("timeline3_senang")
	#get_tree().change_scene_to_file("res://DialogueScene.tscn")
