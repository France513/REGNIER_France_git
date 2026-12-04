extends Area2D

@export var jewel_type : Jewels.JewelType = Jewels.JewelType.AMETHIST
var jewel

const AMETHIST_TEXTURE = preload("res://Assets/Images/Items/particle_pink.png")
const DIAMOND_TEXTURE = preload("res://Assets/Images/Items/particle_blue.png")
const EMERAULD_TEXTURE = preload("res://Assets/Images/Items/particle_green.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	jewel = Jewels.new(jewel_type)
	jewel.display_stats()
	texture_jewels()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if (body.name == "Player2") :
		GameManager.score += jewel.points
		print("Score Total :  ", GameManager.score)
		GameManager.collect_item(jewel._name)
		print(GameManager.collected_items)
		self.queue_free()

func texture_jewels() -> void:
	match jewel_type : 
		Jewels.JewelType.AMETHIST:
			$JewelSprite.texture = AMETHIST_TEXTURE
		Jewels.JewelType.DIAMOND:
			$JewelSprite.texture = DIAMOND_TEXTURE
		Jewels.JewelType.EMERAULD:
			$JewelSprite.texture = EMERAULD_TEXTURE
