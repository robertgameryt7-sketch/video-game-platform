extends Node2D
class_name DirectionLogicBullet

@onready var animated_sprite_bullet: AnimatedSprite2D = %AnimatedSpriteBullet2D
@onready var movement_logic_bullet: Node2D = %MovementLogicBullet

const bullet_orientations: Dictionary = {
	0: 45,
	1: 90,
	2: 135,
	3: 180,
	4: 225,
	5: 270,
	6: 315,
	7: 360,
}

func ready() -> void:
	movement_logic_bullet.send_bullet_movement.connect()

func orient_to_bullet() -> void:
	pass
