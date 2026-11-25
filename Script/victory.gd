extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var scoreLabel : Label = $ScoreLabel
	var score = (GameManager.score)
	var message : String = str(score)
	scoreLabel.text = message
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
