extends Node

signal movement_key_has_been_pressed
signal jump_key_has_been_pressed



var movement_keys_to_press: Dictionary = {
	"left": {
		"signal": movement_key_has_been_pressed,
		"function": send_walking_key_pressed
	},
	
	"right": {
		"signal": movement_key_has_been_pressed,
		"function": send_walking_key_pressed
	},
	
	"jump": {
		"signal":  jump_key_has_been_pressed,
		"function": ""
	},
}

func key_movement_observer(event: InputEvent) -> void:
	for movement_pulse in movement_keys_to_press:
		if not is_key_usable(movement_pulse, event):
			continue
		

func is_key_usable(movement_pulse: String, event: InputEvent) -> bool: 
	var key_pressed_was_on_walking: bool = movement_keys_to_press[movement_pulse]["Signal"] == movement_key_has_been_pressed
	var key_pressed_was_on_jump: bool = movement_keys_to_press[movement_pulse]["Signal"] == jump_key_has_been_pressed
	if key_pressed_was_on_walking == true or key_pressed_was_on_jump == true:
		return event.is_action_pressed(movement_pulse) or event.is_action_released(movement_pulse)
	else:
		return false

func send_walking_key_pressed() -> void:
	var direction_of_walking = Input.get_axis("left", "right")
	movement_key_has_been_pressed.emit()
