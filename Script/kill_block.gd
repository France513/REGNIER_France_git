extends AnimatableBody2D

#plus utilisé car on utilise les targets pour faire déplacer la platforme
#@export var position_linear_mvt : Vector2 = Vector2 (0,0)

@onready var targetA: Marker2D = $"../MarkerSpike2DStart"
@onready var targetB: Marker2D = $"../MarkerSpike2DEnd"


@export var linear_speed : float = 200

var platform_direction_normali : Vector2 = Vector2 (0,0)

#variable booleene pour les changements de direction
var direction_B : bool = true



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
#!différence entre _process(delta) et _physics_process(delta) : La première est appelée à chaque image affichée (fps). Sa fréquence dépend des perfs du jeu et peut varier.
#On l'utlise princip. pour les éléments qui ne nécessite pas de calculs physiques : effets visuels, interfaces, animations,...

#La deuxième est appelée à intervalles régulier(60x/sec par défaut), indépendamment des FPS.
#On l'utilise pour les déplacements physique, la gravité et les collisions. 

func _physics_process(delta: float) -> void:

	#La plateforme monte - plus utilisé car on utilise les target
	#position = position + position_linear_mvt * delta
	
	platform_direction_normali = targetB.position - position 
	
	platform_direction_normali = platform_direction_normali.normalized()

	position = position + platform_direction_normali * linear_speed * delta

	#print("Plateforme position: ", position)

	if position.distance_to(targetB.position) <5 :
		direction_B = false
	
	if direction_B == false :
		platform_direction_normali = targetA.position - position 
	
		platform_direction_normali = platform_direction_normali.normalized()

		position = position + platform_direction_normali * linear_speed * delta
	
	if position.distance_to(targetA.position) <5 :
		direction_B = true
	
	
