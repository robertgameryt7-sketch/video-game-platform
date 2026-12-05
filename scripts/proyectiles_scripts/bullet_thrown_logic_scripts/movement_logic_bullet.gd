extends Node2D
class_name MovementLogicBullet
#

signal send_bullet_movement(new_movement: Vector2)

@export var bullet_speed: float 
@export var distance_from_the_player_and_the_shot: float 

var bullet_direction: Vector2

func prepare_bullet_position(pos: Vector2, dir: Vector2) -> void:
	var new_position = pos + dir * distance_from_the_player_and_the_shot
	bullet_direction = dir
	send_bullet_movement.emit(new_position)

func perform_bullet_movement(pos: Vector2, delta: float) -> void:
	var new_position: Vector2 =  pos + bullet_direction * bullet_speed * delta
	send_bullet_movement.emit(new_position)
