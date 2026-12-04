extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Vide le score au démarrage du level
	GameManager.score = 0
	#Vide le dictionnaire au démarrage du level
	GameManager.collected_items.clear()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_end_carrot_end_game() -> void:
	print("Signal reçu")
	get_tree().change_scene_to_file("res://Scenes/Victory.tscn")
	
