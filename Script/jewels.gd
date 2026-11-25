class_name Jewels
extends Items


enum JewelType {AMETHIST, DIAMOND, EMERAULD}
var jewel_Type: JewelType


var jewels_Type: JewelType : 
	set (value) :
		jewel_Type = value
		update_name()
		update_points()
	get: 
		return jewel_Type


func _init(p_jewelType : JewelType) -> void:
	jewels_Type = p_jewelType


func update_name() -> void :
	match jewels_Type:
		JewelType.AMETHIST:
			_name = "Shy Amethist"
			
		JewelType.DIAMOND:
			_name = "Bright Diamond"
			
		JewelType.EMERAULD:
			_name = "Green Emerauld"
			

func update_points() -> void:
	match jewels_Type : 
		JewelType.AMETHIST:
			points = 20
			
		JewelType.DIAMOND:
			points = 100
			
		JewelType.EMERAULD:
			points = 50
			
func display_stats() -> void :
	print("Nom : ", _name, " and points : ", points)
