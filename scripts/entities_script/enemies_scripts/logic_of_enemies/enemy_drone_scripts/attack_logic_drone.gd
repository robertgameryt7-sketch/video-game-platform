extends Node2D

@onready var detection_logic_enemies: Node2D = %DetectionLogicEnemies
@onready var attack_timer: Timer = %AttackTimer

@export var area_explosion_damage: int = 25

var the_enemy_can_launch_attacks: bool = false


func _ready() -> void:
	detection_logic_enemies.connect("an_entity_has_just_been_registered", launching_drone_attacks_against_the_entity)
	attack_timer.timeout.connect(the_enemy_can_launch_an_attack)

# Esta función se encarga de realizar el daño por explosión hacia el enemigo quitandole cierta cantidad de puntos de vida al ser llamada.
# 

func perform_area_explosion(entity: CharacterBody2D) -> void:
	if entity.is_in_group("Players"):
		entity.received_damage(area_explosion_damage)

func launching_drone_attacks_against_the_entity(_registered_entity: CharacterBody2D) -> void:
	pass

func the_enemy_can_launch_an_attack() -> void:
	pass 
