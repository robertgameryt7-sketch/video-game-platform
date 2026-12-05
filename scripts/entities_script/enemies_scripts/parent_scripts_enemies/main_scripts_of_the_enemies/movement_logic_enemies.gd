extends Node2D
class_name MovementLogicEnemies


@warning_ignore("unused_signal")
signal send_enemy_target_movement(movement_of_the_enemy_to_entity: Vector2)
@warning_ignore("unused_signal")
signal the_enemy_just_moved

@onready var parent_script_enemy: CharacterBody2D = $"../../.."
@onready var detection_logic_enemy: Node2D = %DetectionLogicEnemies

# Recuerda definir la variable de velocidad del enemigo.
# Dependiendo de las capacidades las cuales tenga el enemigo va a poder moverse mas rapido o mas lento.
# Si no se asigna ningún valor a esta variable el enemigo simplemente no se va a mover.

@export var speed_of_the_enemy: float 

var target_entity: CharacterBody2D = null
var new_movement: Vector2 = Vector2.ZERO


func _ready() -> void:
	detection_logic_enemy.an_entity_has_just_been_registered.connect(func(registered_entity) -> void: target_entity = registered_entity)
	detection_logic_enemy.entity_left_detection_area.connect(func() -> void: target_entity = null);

func stop_enemy_movement() -> void:
	new_movement = Vector2.ZERO
	send_movement_to_the_enemy(new_movement)

func send_movement_to_the_enemy(new_enemy_movement: Vector2) -> void:
	send_enemy_target_movement.emit(new_enemy_movement)

# No tengo definido para que sirve esta función. !(podría ser importante así que no borrar)
func perform_enemy_movement_towards_the_player() -> void:
	if target_entity != null and is_instance_valid(target_entity):
		pass
