extends Node

const ralentizacion_de_mundo := 0.15
var lento := false

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("crafteo"):
		ralentizar_tiempo()



##########################################################
func ralentizar_tiempo():
	if lento == false:
		lento = true
		Engine.time_scale = ralentizacion_de_mundo
		AudioServer.playback_speed_scale = Engine.time_scale
	else:
		lento = false
		Engine.time_scale = 1.0
		AudioServer.playback_speed_scale = Engine.time_scale
