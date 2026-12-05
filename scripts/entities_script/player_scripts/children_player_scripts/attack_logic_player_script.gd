extends Node2D

signal attack_warning_from_player
signal send_player_aiming_direction(player_aiming_direction: Vector2i)

@onready var attack_timer: Timer = %AttackTimer

var player_can_attack: bool = true
var player_has_bullets: bool = false
@export var player_bullets: int = clamp(100, 0, 100)

func _ready() -> void:
	attack_timer.timeout.connect(func() -> void: attack_timer.start())

func _process(_delta: float) -> void:
	player_attack_observer()
	mouse_movement_verifier()

func player_attack_observer() -> void:
	if Input.is_action_just_pressed("attack") and not attack_timer.is_stopped():
			attack_warning_from_player.emit()
			player_bullets -= 1

func mouse_movement_verifier() -> void:
	var past_movement_of_the_player_mouse: Vector2 = Vector2.ZERO
	var player_mouse_location: Vector2 = get_local_mouse_position().normalized()
	if past_movement_of_the_player_mouse != player_mouse_location:
		sprite_torso_player_bullet_aiming_logic(player_mouse_location)
		past_movement_of_the_player_mouse = player_mouse_location

func sprite_torso_player_bullet_aiming_logic(raw_dir: Vector2) -> void:
	var adjusted_dir = Vector2i(round(raw_dir.x), round(raw_dir.y))
	send_player_aiming_direction.emit(adjusted_dir)

func player_bullets_observer() -> bool:
	if player_bullets <= 0:
		return false
	else:
		return true
