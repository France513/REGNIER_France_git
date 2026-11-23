extends CanvasLayer

var counter : int = 0

@onready var label_clic : Label = $Node/Coins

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
	
