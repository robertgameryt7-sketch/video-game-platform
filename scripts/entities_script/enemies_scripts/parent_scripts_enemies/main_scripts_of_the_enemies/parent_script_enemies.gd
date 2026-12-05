extends CharacterBody2D
class_name EnemiesLogicParentScript

signal send_the_parent_script_data_to_all_child_scripts(enemy_structure_body: CharacterBody2D)


@onready var movement_logic_enemies_script: Node2D = %MovementLogicEnemies
@onready var detection_logic_enemies_script: Node2D = %DetectionLogicEnemies
@onready var life_system_enemy: Node2D = %LifeSystemEnemies

func _ready() -> void:
	movement_logic_enemies_script.send_enemy_target_movement.connect(move_the_enemy_with_the_data_obtained)
	inject_all_the_data_into_itself_to_send_it_to_other_scripts()

func inject_all_the_data_into_itself_to_send_it_to_other_scripts() -> void:
	var primary_enemy_data: CharacterBody2D = self
	emit_signal("send_the_parent_script_data_to_all_child_scripts", primary_enemy_data)

func send_amount_of_damage(amount_damage: int) -> void:
	life_system_enemy.take_damage(amount_damage)

func move_the_enemy_with_the_data_obtained(movement_of_the_enemy: Vector2) -> void:
	velocity =  movement_of_the_enemy

func _physics_process(_delta: float) -> void:
	execute_the_enemy_movement_logic()

func execute_the_enemy_movement_logic() -> void:
	move_and_slide()
