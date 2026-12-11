class_name CameraComponent
extends Node

@export_category("Referencias")
@export var body: CharacterBody2D
@export var pcam: PhantomCamera2D
@export var animation_component: AnimationComponent

@export_category("Configuración")
@export var distancia_adelanto: float = 60.0
@export var suavizado_adelanto: float = 5.0
@export var zoom_por_defecto: Vector2 = Vector2(1.0, 1.0)
@export var suavizado_zoom: float = 8.0

var _zoom_objetivo: Vector2

func _ready() -> void:
	_zoom_objetivo = zoom_por_defecto
	if pcam != null and body != null:
		pcam.follow_target = body
		pcam.zoom = zoom_por_defecto

func _process(delta: float) -> void:
	if pcam == null or body == null:
		return

	# Look-ahead: desplaza suavemente el offset hacia donde mira el jugador
	var dir: float = animation_component.facing_direction if animation_component != null else 1.0
	var offset_x_objetivo: float = dir * distancia_adelanto
	pcam.follow_offset.x = lerpf(pcam.follow_offset.x, offset_x_objetivo, suavizado_adelanto * delta)

	#  Interpolación suave de zoom
	pcam.zoom = pcam.zoom.lerp(_zoom_objetivo, suavizado_zoom * delta)

func cambiar_zoom_objetivo(nuevo_zoom: Vector2) -> void:
	_zoom_objetivo = nuevo_zoom
