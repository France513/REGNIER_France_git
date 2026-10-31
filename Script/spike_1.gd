extends Sprite2D

var speed : int = 50


var index : int = 0

@export var zone : Array[Marker2D] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	var spike_direction : Vector2 = Vector2(0,0)
	
	spike_direction = zone[index].position - position
	spike_direction = spike_direction.normalized()
	

	if position.distance_to(zone[index].position) >5 :
		position = position + spike_direction * speed * delta

	else : 
		change_direction()
		#print("Index: ", zone_index)
		#print("Livraisons: ", delivery)
		

	
func change_direction() -> void:
	index += 1
	#print("position des pics : ", position)
	#print("index avant chgmnt : ", index)
	#.size permet de récupérer la taille du tableau (pas besoin de mettre le nombre max d'élément du tableau)
	if index >= zone.size() :
		index = 0
		

	
	
	
