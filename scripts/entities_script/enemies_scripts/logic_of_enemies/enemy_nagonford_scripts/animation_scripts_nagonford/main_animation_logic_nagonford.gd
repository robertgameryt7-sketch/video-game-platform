extends Node2D

@warning_ignore("unused_signal")
signal damage_animation_start
signal damage_animation_finish
signal attack_animation_finish
signal death_animation_finish

@onready var animated_sprite_2d_nagonford: AnimatedSprite2D = %AnimatedSprite2DNagonFord
@onready var movement_logic_enemy: Node2D = %MovementLogicEnemies
@onready var detection_logic_enemy: Node2D = %DetectionLogicNagonFord
@onready var attack_logic_nagonford: Node2D = %AttackLogicNagonFord
@onready var life_system_enemy: Node2D = %LifeSystemEnemies

var enemy_animation = {
	1: "Idle",
	2: "Walk",
	3: "DamageReceived",
	4: "Attack",
	5: "Dead"
}

var current_enemy_animation: int = 1:
	set(new_animation_of_the_enemy):
		if new_animation_of_the_enemy != current_enemy_animation:
			current_enemy_animation = new_animation_of_the_enemy 
			change_enemy_animation(new_animation_of_the_enemy)

var the_enemy_is_attacking: bool = false:
	set(new_boolean_value):
		if new_boolean_value != the_enemy_is_attacking:
			the_enemy_is_attacking = new_boolean_value

# Esta variable booleana sirve para detectar si el enemigo se encuentre herido en ese preciso momento para que según la logica del script
# Podemos verificar si el enemigo se encuentre herido.
var the_enemy_is_wounded: bool = false

# Esta variable booleana sirve para detectarx si el enemigo se encuentra en el estado de muerto, en este preciso momento para que segun la logica del Script. Podamos verificar si el enemigo se encuentra herido.

var the_enemy_just_died: bool = false

var enemy_pursuing_entity: bool = false

func _ready() -> void:
	movement_logic_enemy.connect("send_enemy_target_movement", create_motion_animation)
	animated_sprite_2d_nagonford.connect("animation_finished", the_enemy_animation_has_just_finished)
	detection_logic_enemy.connect("an_entity_has_just_been_registered", func(_entity_registered) -> void: enemy_pursuing_entity = true)
	detection_logic_enemy.connect("entity_left_detection_area", the_enemy_cannot_chase_the_entity)
	life_system_enemy.connect("damage_was_done_to_the_entity", the_enemy_just_lost_a_life)
	attack_logic_nagonford.connect("attack_started", the_enemy_has_just_attacked)
	life_system_enemy.connect("the_entity_has_just_died", start_death_animation)

# Esta función sirve para verificar si el enemigo no puede persiguir a la entidad
# Modifica la variable "enemy_pursuing_entity"  a false
# Verifica si alguna animación la cual mantiene al personaje quieto acaba de finalizar.
# Si es así coloca a la variable "current_enemy_animation" al valor 1. El cual es el valor de "Idle" (Mantenerse en su misma posición)

func the_enemy_cannot_chase_the_entity() -> void:
	enemy_pursuing_entity = false
	if the_enemy_does_not_finish_its_animation() == false:
		current_enemy_animation = 1

# Esta función tiene como objetivo hacer la mención a todo el script y hacia los demás scripts del aviso de parte de la señal "damage_was_done_to_the_entity" del script "attack_logic_nagonford". Sus acciones son las siguientes:
# Cambiar el valor de la variable booleana the_enemy_is_wounded,
# Enviar la señal hacia los demás scripts dando a entender que la animación de daño del enemigo acaba de iniciar
# Cambiar la animación actual a la animación 3 (la cual es herido).

func the_enemy_just_lost_a_life() -> void:
	the_enemy_is_wounded = true
	emit_signal("damage_animation_start")
	current_enemy_animation = 3

# Esta función se encarga de realizar las acciones ante el aviso que el script attack_logic_nagonford acaba de iniciar el ataque hacia el jugador
# Lo cual manda a ordenar a que este script realiza la logica para que reproduzca la animación de ataque.
# La función va a cambiar el valor de la variable la variable the_enemy_is_attacking a true. Para evitar que se reproduzcan otras animaciones del enemigo ya que se va a realizar una verificación con esta variable en otras funciones.
# Va a cambiar el valor de la variable "current_enemy_animation" al valor de 5 el cual es el valor de la animación de ataque del enemigo.

func the_enemy_has_just_attacked() -> void:
	if the_enemy_does_not_finish_its_animation() == false:
		the_enemy_is_attacking = true
		current_enemy_animation = 4

func start_death_animation():
	the_enemy_just_died = true
	current_enemy_animation = 5

# Esta función se dedica a realizar la verificación para que la animación de caminata o Idle se ejecute dependiendo del valor actual de la variable que reciba como parametro y las variables globales de este script:
# Variable (parametro de la función) calculated_target_movement. Esta variable tiene la posición actuall del objetivo de la entidad.
# Variable enemy_pursuing_entity: Detecta si es que el enemigo estaba o esta persiguiendo a la entidad si es que su valor es TRUE. Si no es el caso va a ser FALSE.
# LOGICA RESPECTIVA:
# Si es que el objetivo de posición del enemigo no es igual a un Vector.ZERO (significa que realmente ha detectado al objetivo). Va a cambiar el valor de la variable current_enemy_animation a 2 (la animación de movimiento). Además de cambiar el valor booleando de la variable enemy_pursuing_entity a 2. Dando entender a todo el script que el enemigo se encuentra persiguiendo a un objetivo.
# Va a mandar a llamar a la función change_the_enemy_focus_on_the_face  para cambiar la orientación de la entidad dependiendo en que lado (izquierda o derecha) se encuentre el objetivo. 
# !--- Si no es el caso ---!
# Va a verificar si la variable enemy_pursuing_entity. Es true. Lo cual significa que se encuentra actualmente persiguiendo a la entidad. Por lo cual de igual manera va a cambiar el valor de la  variable current_enemy_animationa 2. (El cual recordemos que es el valor de la animación de caminata de nagonford).
# Si no es el caso, significa que el enemigo no se encuentra persiguiendo una entidad. Se va a asignar el valor de 1 a la variable current_enemy_animation. (El cual es la animación de Idle). 

func create_motion_animation(calculated_target_movement: Vector2) -> void:
	if the_enemy_does_not_finish_its_animation():
		return
	else:
		if calculated_target_movement != Vector2.ZERO:
			current_enemy_animation = 2
			enemy_pursuing_entity = true
			change_the_enemy_focus_on_the_face(calculated_target_movement)
		elif calculated_target_movement == Vector2.ZERO:
			if enemy_pursuing_entity == true:
				current_enemy_animation = 2
			else: 
				current_enemy_animation = 1

# Esta función se encarga revisar si alguno de los tres estados de animación booleanos son verdaderos
# La función retorna true. Lo cual significa que no se puede cambiar la animación.
# Si sucede al contrario la función va a retornar false dando a entender que la animación del enemigo no se encuentra en ninguno de esos estados.

func the_enemy_does_not_finish_its_animation() -> bool:
	if the_enemy_is_wounded or the_enemy_is_attacking or the_enemy_just_died:
		return true
	else:
		return false

# Esta función se encarga de cambiar la orientación del sprite del enemigo dependiendo de donde se encuentre el jugador en las dos dimensiones.

func change_the_enemy_focus_on_the_face(calculated_target_movement) -> void:
	if calculated_target_movement.x > 0:
		animated_sprite_2d_nagonford.flip_h = false
	elif calculated_target_movement.x < 0:
		animated_sprite_2d_nagonford.flip_h = true

# Esta función se encarga de reproducir la nueva animación del enemigo dependiendo del parametro que revisa. 
# El parametro tiene que ser alguna de las 5 animaciones las cuales tiene el enemigo. Además de ser llamado en momentos logicos

func change_enemy_animation(new_animation_of_the_enemy):
	if enemy_animation.has(new_animation_of_the_enemy):
		var name_of_the_animation_which_will_be_played = enemy_animation[new_animation_of_the_enemy] 
		animated_sprite_2d_nagonford.play(name_of_the_animation_which_will_be_played)
		perform_smooth_transition_upon_enemy_animation_change()

# Esta función se encarga de observar, si la animación finaliza es la animación de daño recibido o la de muerte.
# Si ese es el caso va a ejecutar señales para realizar una logica aparte en otro script.

func the_enemy_animation_has_just_finished() -> void:
	if animated_sprite_2d_nagonford.animation == enemy_animation[3]:
		damage_animation_finish.emit()
		the_enemy_is_wounded = false
	elif animated_sprite_2d_nagonford.animation == enemy_animation[4]:
		the_enemy_is_attacking = false
		attack_animation_finish.emit()
	elif animated_sprite_2d_nagonford.animation == enemy_animation[5]:
		death_animation_finish.emit()


# Esta función se  encarga de crear un Tween para realizar un efecto atractivo ante algún cambio de animación del personaje.

func perform_smooth_transition_upon_enemy_animation_change() -> void:
	var tween = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	animated_sprite_2d_nagonford.scale = Vector2(0.55, 0.66)
	tween.tween_property(animated_sprite_2d_nagonford, "scale", Vector2(0.59, 0.61), 0.15)
