extends Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Menghubungkan sinyal tombol ke fungsi _on_button_pressed menggunakan Callable
	connect("pressed", Callable(self, "_on_button_pressed"))

# Fungsi yang dipanggil saat tombol diklik
func _on_button_pressed() -> void:
	# Ganti scene ke DialogScene
	get_tree().change_scene_to_file("res://select_level.tscn")  # Ganti path sesuai lokasi DialogScene.tscny
	#Dialogic.start("timeline2")
