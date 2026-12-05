extends Node
# Script principal acerca sobre la logica de controles y gameplay del jugador.
# ¿QUE REALIZA ESTE SCRIPT?
# Este script observa el pulsamiento de las diferentes teclas del teclado del jugador para realizar una mecanica respectiva dentro del videojuego.

signal movement_key_has_been_pressed(direction_pressed)

signal attack_key_has_been_pressed

signal jump_key_has_been_pressed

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
	if movement_control_logic.is_the_event_that_was_pressed_a_walking(event):
		movement_key_has_been_pressed.emit(movement_control_logic.send_walking_key_pressed())
	elif movement_control_logic.is_the_event_that_was_pressed_a_jump(event):
		jump_key_has_been_pressed.emit()
