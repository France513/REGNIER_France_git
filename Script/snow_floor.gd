extends StaticBody2D

var first_speed : float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_snow_area_2d_body_entered(body: Node2D) -> void:
	var speed = 300.00
	if body.is_in_group("Player2"):
		first_speed = body.SPEED
		print("ok")
		body.SPEED = first_speed + speed


	


func _on_snow_area_2d_body_exited(body: Node2D) -> void:
	
	if body.is_in_group("Player2"):
		
		print("out")
		body.SPEED = first_speed
		
