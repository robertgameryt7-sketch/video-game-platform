extends Node2D
# Script principal acerca sobre la logica de controles y gameplay del jugador.
# ¿QUE REALIZA ESTE SCRIPT?
# Este script observa el pulsamiento de las diferentes teclas del teclado del jugador para realizar una mecanica respectiva dentro del videojuego.

signal attack_key_has_been_pressed

signal change_object_key_has_been_pressed

@onready var movement_control_logic: Node = %MovementControlLogic


var pulsation_cases: Dictionary = {

	"attack": {
		"signal": attack_key_has_been_pressed,
	},
	
	"changeObject": {
		"signal": change_object_key_has_been_pressed,
	} 
}

func _input(event: InputEvent) -> void:
	movement_control_logic.was_the_move_key_pressed(event)
