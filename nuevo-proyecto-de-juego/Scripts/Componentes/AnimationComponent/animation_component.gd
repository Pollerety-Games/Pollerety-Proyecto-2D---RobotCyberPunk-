class_name AnimationComponent
extends Node

@export_category("Referencias")
@export var Miplayer: CharacterBody2D
@export var sprite: AnimatedSprite2D

var facing_direction: float = 1.0

# Soporte para habilidades crafteadas (opcional por ahora)
var anim_prefix: String = "" # Ej: "sword_" cambia "idle" por "sword_idle"
var _is_playing_action: bool = false

func _process(_delta: float) -> void:
	if Miplayer == null or sprite == null or _is_playing_action:
		return

	#Voltear el sprite según la velocidad horizontal
	if Miplayer.velocity.x > 0.1:
		facing_direction = 1.0
		sprite.flip_h = false
	elif Miplayer.velocity.x < -0.1:
		facing_direction = -1.0
		sprite.flip_h = true

	# Determinar animación base
	var base_anim: String = "Idle"
	if not Miplayer.is_on_floor():
		base_anim = "Jump" if Miplayer.velocity.y < 0.0 else "Fall"
	elif abs(Miplayer.velocity.x) > 10.0:
		base_anim = "Walk"

	#Reproducir (si la habilidad tiene prefijo y existe, la usa; si no, usa la base)
	var target_anim: String = anim_prefix + base_anim
	if sprite.sprite_frames != null and sprite.sprite_frames.has_animation(target_anim):
		_play_if_different(target_anim)
	else:
		_play_if_different(base_anim)

func _play_if_different(anim_name: String) -> void:
	if sprite.sprite_frames != null and sprite.sprite_frames.has_animation(anim_name):
		if sprite.animation != anim_name:
			sprite.play(anim_name)

# Para cuando una habilidad dispare una animación única (ej. un tajo o disparo)
func play_action(anim_name: String) -> void:
	if sprite.sprite_frames != null and sprite.sprite_frames.has_animation(anim_name):
		_is_playing_action = true
		sprite.play(anim_name)
		await sprite.animation_finished
		_is_playing_action = false
