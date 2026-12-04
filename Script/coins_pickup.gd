extends Area2D

@export var coin_type : Coins.CoinsType = Coins.CoinsType.GOLD
var coin

const GOLD_TEXTURE = preload("res://Assets/Images/Items/gold_1.png")
const SILVER_TEXTURE = preload("res://Assets/Images/Items/silver_1.png")
const COPPER_TEXTURE = preload("res://Assets/Images/Items/bronze_1.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	coin = Coins.new(coin_type)
	coin.display_stats()
	texture_coins()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if (body.name == "Player2") :
		GameManager.score += coin.points
		print("Score Total :  ", GameManager.score)
		GameManager.collect_item(coin._name)
		print(GameManager.collected_items)
		self.queue_free()

func texture_coins() -> void:
	match coin_type : 
		Coins.CoinsType.GOLD:
			$CoinSprite.texture = GOLD_TEXTURE 
		Coins.CoinsType.SILVER:
			$CoinSprite.texture = SILVER_TEXTURE 
		Coins.CoinsType.COPPER:
			$CoinSprite.texture = COPPER_TEXTURE 
