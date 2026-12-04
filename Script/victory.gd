extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var scoreLabel : Label = $ScoreLabel
	var score = (GameManager.score)
	var message : String = str(score)
	scoreLabel.text = message
	
	
	var itemsLabel : Label = $ItemsLabel
	var item = (GameManager.collected_items)
	var message2 : String = ""
	
	message2 = "Objets récoltés :" 
	for item_name in item :
		message2 += "\n" + item_name + ":" + str(item[item_name]) 
		print(item_name, item[item_name])

	
	itemsLabel.text = message2
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Level.tscn")
