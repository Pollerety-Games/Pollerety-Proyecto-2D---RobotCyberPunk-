extends Node
#script del inventario

signal inventario_cambiado(slots: Array[Slot])

class Slot:
	var datos: ItemData = null  # null = slot vacío
	var cantidad: int = 0

@export_range(1, 100) var max_slots: int
@export_range(1, 999) var max_stack: int

var slots: Array[Slot] = []


func _ready() -> void:
	for i in max_slots:
		slots.append(Slot.new())

func _on_colision_objetos_area_entered(area: Area2D) -> void:
	if not area is Item:
		return
	var item := area as Item
	if add_item(item.datos):
		item.queue_free()
		inventario_cambiado.emit(slots)
	else:
		print("Inventario lleno")


func add_item(datos: ItemData) -> bool:
	for slot in slots:
		if slot.datos == datos and slot.cantidad < max_stack:
			slot.cantidad += 1
			return true
			
	for slot in slots:
		if slot.datos == null:
			slot.datos = datos
			slot.cantidad = 1
			return true
			
	return false
