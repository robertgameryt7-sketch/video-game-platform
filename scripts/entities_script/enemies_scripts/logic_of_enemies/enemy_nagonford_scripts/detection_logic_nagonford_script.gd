extends DetectionLogicEnemyScript

signal an_entity_has_just_entered_the_attack_area(entity: CharacterBody2D)

@onready var nagon_ford_soil_checker: RayCast2D  = %NagonFordSoilChecker
@onready var area_attack_detection: Area2D =  %AreaAttackDetection

var enemy_data: CharacterBody2D = null

func _ready() -> void:
	super()
	area_attack_detection.connect("body_entered", an_entity_has_just_entered_the_collision_area_attack)

@warning_ignore("shadowed_variable_base_class")
func an_entity_has_just_entered_the_collision_area_attack(entity: CharacterBody2D) -> void:
	if entity.is_in_group("Characters_controlled_by_the_player"):
		emit_signal("an_entity_has_just_entered_the_attack_area", entity)
