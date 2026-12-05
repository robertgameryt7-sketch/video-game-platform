extends MovementLogicEnemies

@onready var life_system_enemy: Node2D = %LifeSystemEnemies
@onready var attack_logic_nagonford: Node2D = %AttackLogicNagonFord
@onready var animation_logic_nagonFord: Node2D = %MainAnimationLogic

var the_enemy_is_attacking: bool = false

var the_enemy_cannot_move_when_damaged_it: bool = false

var the_enemy_is_dead: bool = false


func _ready() -> void:
	super()
	life_system_enemy.damage_was_done_to_the_entity.connect(func() -> void: the_enemy_cannot_move_when_damaged_it = true)
	life_system_enemy.the_entity_has_just_died.connect(func() -> void: the_enemy_is_dead = true)
	animation_logic_nagonFord.damage_animation_finish.connect(func() -> void: the_enemy_cannot_move_when_damaged_it = false)
	attack_logic_nagonford.attack_started.connect(func() -> void: the_enemy_is_attacking = true)
	attack_logic_nagonford.attack_ended.connect(func() -> void: the_enemy_is_attacking = false)

# En esta función proccess. Va a dedicarse a llamar cada 60 frames a la función "checker_if_the_enemy_can_move". Para validar si el enemigo se puede mover hacia el jugador. 
# No va a utilizar el parametro "delta". No lo necesitamos.
# Para tener un mayor contexto de porque realizamos esto. Ver la función "checker_if_the_enemy_can_move".

func _process(_delta: float) -> void:
	checker_if_the_enemy_can_move()

# Esta función se dedica revisar atravez de las dos variables booleana y una mandada hacia una función del script attack_logic_nagonford, "is_target_in_attack_range", la cual de igual manera va a retornar un valor booleano. 
# Si el valor de las tres variables son "True".
# Va a ejecutar a la función  "logic_for_stopping_the_enemy_movement". La cual detiene el movimiento del enemigo dando a entender que ya no esta persiguiendo al enemigo. (Para más información ver la función logic_for_stopping_the_enemy_movement)
# Si no es el caso va a ejecutar la función "move_nagonford_towards_the_player". La cual va a mover al enemigo según el calculo desde la posición del enemigo a la posición del jugador(Persiguirlo para atacarlo). (Para más información ver la función move_nagonford_towards_the_player)

func checker_if_the_enemy_can_move() -> void:
	if the_enemy_cannot_move_when_damaged_it == true or the_enemy_is_attacking == true or attack_logic_nagonford.is_target_in_attack_range() or the_enemy_is_dead == true:
		stop_enemy_movement()
	else:
		move_nagonford_towards_the_player()

func move_nagonford_towards_the_player() -> void:
	if parent_script_enemy != null and is_instance_valid(parent_script_enemy):
		var current_velocity = parent_script_enemy.velocity
		logic_calculates_of_the_enemy_objective_movement(current_velocity)

func logic_calculates_of_the_enemy_objective_movement(current_velocity) -> void:
	if target_entity and is_instance_valid(target_entity):
		var direction_x = sign(target_entity.global_position.x - global_position.x) 
		if direction_x != 0:
				current_velocity.x = direction_x * speed_of_the_enemy
		else:
				current_velocity.x = 0.0
	else:
			current_velocity.x = 0.0
	new_movement = Vector2(current_velocity.x, 0)
	send_movement_to_the_enemy(new_movement)
