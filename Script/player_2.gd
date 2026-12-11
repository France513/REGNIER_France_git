extends CharacterBody2D

@onready var sprite_2d : AnimatedSprite2D = $AnimatedSprite2D

var SPEED = 500.0 #vitesse du personnage
var screen_size #taille de la fenetre de jeu 
@export var acceleration : float = 0.3

const JUMP_VELOCITY = -450.0

# definit la variable musique 
@onready var jump_player: AudioStreamPlayer2D = $JumpSound

#physic process : fct native appelée auto à chaque mise à jour physique (+- 60x/s)
func _physics_process(delta: float) -> void:
		
	# Add the gravity.
	if not is_on_floor():
		#velocity est natif à Godot dans CharacterBody2D et est de type Vector2
		#Ici on ajoute à à la valeur actuelle de velocity : l'effet de gravité (natif) * delta (temps écoulé depuis la précedente mise à jour physique (frame)) 
		#Dans ce projet, la gravité agit principalement sur velocity.y donc la vitesse verticale
		velocity += get_gravity() * delta
		$AnimatedSprite2D.play("up")

	# Handle jump.
	if Input.is_action_just_pressed("move_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# Get_axis() renvoie généralement à une valeur compris entre 1 et -1. Droite : 1 et Gauche : -1. Si on appuye sur rien : 0
	# Donc si on on a velocity.x = 1 x 500 = 500 pixel /sec vers la droite
	# Donc si on on a velocity.x = -1 x 500 = -500 pixel /sec vers la gauche
	# Donc si on on a velocity.x = 0 x 500 = 0 -> on avance pas
	var direction := Input.get_axis("move_left", "move_right")

	if direction:
		velocity.x = lerp(velocity.x, direction * SPEED, acceleration)
		if is_on_floor():
			$AnimatedSprite2D.play("walk")
	else:
		#move toward : "Rapprocher de la valeur" -> ici on dit que la velocité x doit se rapprocher de la vitesse 0
		#move_toward(vitesse_actuelle, vitesse à atteindre, diminution max à chaque appel) -> on peut diminuer ou augmenter la vitesse.
		#Si on met 30 à la variation de vitesse (velocity.x, 30, SPEED), c'est la quantité maximale dont sa vitesse chnage à chaque appel : 500 -> 470 -> 440...
		#Par contre si on met (velocity.x, 100, 30), la vitesse diminue progressivement (30/frame) pour arriver à 100
		#Ici comme speed = 500, le perso passe de 500 à 0 quand on relache la touche.
		velocity.x = move_toward(velocity.x, 0, SPEED)
		#On arrete l'input de l'animationSprite2D
		$AnimatedSprite2D.stop()
	
	if (Input.is_action_just_pressed("Sound_jump")):
		jump_player.play()

	if (not is_zero_approx(direction)):
		sprite_2d.flip_h = (direction < 0)
	#Utiliser la vitesse (velocity) pour déplacer réellement le personnage. Natif et liée à characterBody2D
	#Permet de : Déplacer, gérer les collisions, faire glisser sur les surfaces, déterminer si le perso touche le sol,...
	move_and_slide()

#Fonction appelée auto quand le noeud est prêt, après son entrée dans l'arbre de scène et après que ses enfants sont devenus prets. 
#Contrairement à physics_process, elle n'est pas appelée contnuellement
#Ici pour screen_size : Quand mon player2 est prêt, récupère la taille de la zone d'affichage et stocke la dans screen_size
func _ready():
	screen_size = get_viewport_rect().size
