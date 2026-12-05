extends Node




const LEFT_KEY_PRESSED: String = "left"
const RIGHT_KEY_PRESSED: String = "right"
const JUMP_KEY_PRESSED: String = "jump"

func is_the_event_that_was_pressed_a_walking(event_pressed: InputEvent) -> bool:
	return (
		event_pressed.is_action_pressed(LEFT_KEY_PRESSED) or event_pressed.is_action_released(LEFT_KEY_PRESSED) or
		event_pressed.is_action_pressed(RIGHT_KEY_PRESSED) or event_pressed.is_action_released(RIGHT_KEY_PRESSED) 
	) 

func is_the_event_that_was_pressed_a_jump(event_pressed: InputEvent) -> bool:
	return event_pressed.is_action_pressed(JUMP_KEY_PRESSED) 

func send_walking_key_pressed():
	var direction_of_walking = Input.get_axis("left", "right")
	print(typeof(direction_of_walking))
	return direction_of_walking
