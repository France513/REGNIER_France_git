extends Node

var score : int = 0

var collected_items : Dictionary [String, int] = {}

func collect_item(item_name : String) -> void : 
	#Vérifier si le nom de l'objet reçu existe dans le dictionnaire
	if collected_items.has(item_name) :
		#On augmente de 1 la quantité associée à cet objet
		collected_items[item_name] += 1 
	else : 
		collected_items[item_name] = 1
