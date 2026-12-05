extends Area2D
class_name BulletThrownParentScript

signal the_bullet_was_fired

@onready var trigger_collision_logic_bullet_thrown: Node2D =  %CollisionLogicBullet
@onready var movement_logic_bullet: Node2D = %MovementLogicBullet
@onready var main_animation_logic_bullet: Node2D = %MainAnimationLogicBullet

func _ready() -> void:
	trigger_collision_logic_bullet_thrown.the_bullet_just_hit_an_entity.connect(func() -> void: queue_free())
	movement_logic_bullet.send_bullet_movement.connect(get_movement_bullet)

func _process(delta: float) -> void:
	movement_logic_bullet.perform_bullet_movement(position, delta)

func start_shot(pos: Vector2, dir: Vector2) -> void:
	movement_logic_bullet.prepare_bullet_position(pos, dir)
	main_animation_logic_bullet.transform_properties_of_the_bullet_when_launched()
	the_bullet_was_fired.emit()

func get_movement_bullet(new_position: Vector2) -> void:
	position = new_position
