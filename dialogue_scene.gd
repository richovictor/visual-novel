extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Memulai dialog dengan timeline tertentu di Dialogic
	Dialogic.start("timeline2")  # Ganti "timeline_name" dengan nama timeline di Dialogic yang kamu buat
func wrong_answer() -> void:
	#Arahkan pemain kembali ke halaman utama
	get_tree().change_scene("res://main.tscn")
