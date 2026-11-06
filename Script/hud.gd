extends CanvasLayer

#Notifies 'main' node that the button has been pressed
signal start_game


func show_message(text):
	$Message.text = text
	$Message.show()
	
func show_game_over():
	show_message("")

	
	$Message.text = "Test"
	$Message.show()


func update_score(score):
	$ScoreLabel.text = str(score)
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
