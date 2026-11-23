class_name Coins
extends Items


enum CoinsType {COPPER, SILVER, GOLD}

var coins_Type: CoinsType : 
	set (value) :
		coins_Type = value
		update_name()
		update_points()
	get: 
		return coins_Type


func _init(p_coinsType : CoinsType) -> void:
	coins_Type = p_coinsType 


func update_name() -> void :
	match coins_Type:
		CoinsType.COPPER:
			_name = "Copper coin"
			
		CoinsType.SILVER:
			_name = "Silver coin"
			
		CoinsType.GOLD:
			_name = "Golden coin"
			

func update_points() -> void:
	match coins_Type : 
		CoinsType.COPPER:
			points = 10
			
		CoinsType.SILVER:
			points = 20
			
		CoinsType.GOLD:
			points = 50


func display_stats() -> void :
	print("Nom : ", _name, " and points : ", points)
