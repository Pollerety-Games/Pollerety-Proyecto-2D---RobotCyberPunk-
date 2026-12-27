extends Node
#script del inventario

func _on_colision_objetos_area_entered(area: Area2D) -> void:
	if area is item:
		print("waos")
	else:
		print("?¿")
