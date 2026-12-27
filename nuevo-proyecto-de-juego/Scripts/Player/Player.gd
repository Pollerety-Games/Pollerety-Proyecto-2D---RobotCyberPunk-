class_name Player
extends CharacterBody2D

@onready var input_component: InputComponent = $Componentes/InputComponent
@onready var movement_component: MovementComponent = $Componentes/ComponenteMovimiento

func _ready() -> void:
	# Conectamos la señal puntual del salto (solo se ejecuta al presionar el botón)
	input_component.jump_pressed.connect(movement_component.jump)

func _physics_process(_delta: float) -> void:
	# Pasamos el valor continuo de movimiento en cada frame de físicas
	movement_component.direction = input_component.move_direction
