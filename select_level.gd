extends Node2D

# File path untuk save data
const SAVE_FILE_PATH = "user://save_data.save"
var current_point  = 0# Awal, default 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Load data ketika game dimulai
	pass

# Fungsi untuk menyimpan nilai point ke file
func save_game() -> void:
	# Menggunakan FileAccess untuk menyimpan data
	var file = FileAccess.open(SAVE_FILE_PATH, FileAccess.WRITE)
	if file:
		file.store_var(Dialogic.VAR.point)
		file.close()
		print("Game saved with point:", Dialogic.VAR.point)

# Fungsi untuk memuat nilai point dari file
func load_game() -> void:
	# Menggunakan FileAccess untuk memuat data
	if FileAccess.file_exists(SAVE_FILE_PATH):
		var file = FileAccess.open(SAVE_FILE_PATH, FileAccess.READ)
		if file:
			Dialogic.VAR.point = file.get_var()
			current_point = Dialogic.VAR.point  # Pastikan current_point sama dengan yang dimuat
			file.close()
			print("Game loaded with point:", Dialogic.VAR.point)
	else:
		print("Save file not found. Starting with default point:", Dialogic.VAR.point)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#print(Dialogic.VAR.point)
	# Cek jika Dialogic.VAR.point berubah
	if Dialogic.VAR.point != current_point:
		print("Point has changed, saving game.")
		save_game()
		current_point = Dialogic.VAR.point  # Update current_point setelah disimpan
		
	#if current_point == 9:
		#current_point +=1
		#Dialogic
		#get_tree().change_scene_to_file("res://ending.tscn")
		
		#Dialogic.start("timeline_ending")
