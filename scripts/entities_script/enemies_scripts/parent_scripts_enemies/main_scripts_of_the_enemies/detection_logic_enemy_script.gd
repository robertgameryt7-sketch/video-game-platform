extends Node2D
class_name DetectionLogicEnemyScript

@onready var area_detector_entity: Area2D = %AreaDetectorEntity

signal an_entity_has_just_been_registered(registered_entity: CharacterBody2D)
signal entity_left_detection_area()

var entity: CharacterBody2D 

var the_entity_data_can_be_sent: bool = false:
	set(new_boolean_value):
		the_entity_data_can_be_sent = new_boolean_value
		send_the_data_of_the_entity_registered_in_the_area_collision()

func _ready() -> void:
	area_detector_entity.connect("body_entered", an_entity_was_detected_from_the_enemy_detection_area)
	area_detector_entity.connect("body_exited", entity_has_just_left_the_enemy_detection_area)

func an_entity_was_detected_from_the_enemy_detection_area(registered_entity: Node2D) -> void:
	if registered_entity.is_in_group("Players"):
		entity = registered_entity
		the_entity_data_can_be_sent = true
func entity_has_just_left_the_enemy_detection_area(registered_entity: Node2D) -> void:
	if registered_entity.is_in_group("Players"):
		entity = null
		the_entity_data_can_be_sent = false

func send_the_data_of_the_entity_registered_in_the_area_collision() -> void:
	if the_entity_data_can_be_sent == true:
		an_entity_has_just_been_registered.emit(entity)
	elif the_entity_data_can_be_sent == false:
		entity_left_detection_area.emit()
