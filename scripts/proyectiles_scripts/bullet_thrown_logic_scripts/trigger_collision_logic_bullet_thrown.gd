extends Node2D

signal the_bullet_just_hit_an_entity()

@onready var parent_script_fire_bullet: Area2D =  $"../.."

@export var amount_of_damage: float

func _ready() -> void:
	parent_script_fire_bullet.connect("body_entered", something_just_collided_with_the_bullet_area)

func something_just_collided_with_the_bullet_area(collided_scene: Node2D) -> void:
	if collided_scene.is_in_group("Enemies"):
		collided_scene.send_amount_of_damage(amount_of_damage)
		the_bullet_just_hit_an_entity.emit()
