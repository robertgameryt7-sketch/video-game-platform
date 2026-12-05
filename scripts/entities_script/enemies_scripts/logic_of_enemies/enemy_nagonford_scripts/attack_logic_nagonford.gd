extends Node2D

@warning_ignore("unused_signal")
signal attack_started
signal send_location_data(target_position: Vector2, position_enemy: Vector2)
signal attack_ended

enum State  {READY, ATTACKING, COOLDOWN }

const ATTACK_ANIMATION: StringName = &"Attack"
const PLAYER_GROUP: StringName = &"Characters_controlled_by_the_player"

@export var damage: int = 1
@export var attack_range_x: float = 40.00
@export var vertical_tolerance: float = 40.00
@export var hit_frame_start: int  = 2
@export var hit_frame_end: int= 3

@onready var movement_logic_enemy: Node2D = %MovementLogicEnemies
@onready var detection_logic_enemy: DetectionLogicEnemyScript = %DetectionLogicEnemies
@onready var life_system_enemy: Node2D = %LifeSystemEnemies
@onready var animation_sprite_2d: AnimatedSprite2D = %AnimatedSprite2DNagonFord
@onready var area_attack_detection: Area2D =  %AreaAttackDetection
@onready var main_animation_logic: Node2D = %MainAnimationLogic

var _state: State = State.READY

var _target_entity: CharacterBody2D = null

var _has_hit_in_this_attack: bool = false

func _ready() -> void:
	area_attack_detection.monitoring = false
	detection_logic_enemy.connect("an_entity_has_just_been_registered", func(entity: CharacterBody2D) -> void: _target_entity = entity)
	detection_logic_enemy.connect("entity_left_detection_area", func() -> void: _target_entity = null)
	detection_logic_enemy.connect("an_entity_has_just_entered_the_attack_area", an_entity_has_just_entered_the_collision_range)
	life_system_enemy.connect("damage_was_done_to_the_entity", func() -> void: _finish_attack())
	animation_sprite_2d.connect("frame_changed", attack_area_verifier)
	main_animation_logic.attack_animation_finish.connect(func() -> void: _finish_attack())
	main_animation_logic.death_animation_finish.connect(func() -> void: _finish_attack())


# Esta función se encarga de verificar si es que el enemigo puede atacar al jugador dependiendo de la verificación del condicional.
# La función se va a ejecutar cada 60 frames ya que es una función_physics_process
# La función va a llamar a la función _start_attack() si es que se cumple la verificación del condicional. La verificación del condicional son las siguientes.
# Si el estado del enemigo es igual a State.READY (lo cual significa que esta listo para atacar)
# Además de realizar la verificación de distancia minima en la cual el enemigo puede atacar con  is_target_in_attack_range() (para mas información de esta función ver su documentación de la misma en su respectivo lugar). 
 
func _physics_process(_delta: float) -> void:
	if _state == State.READY and is_target_in_attack_range():
		_start_attack()

# Esta función verifica que si el objetivo de la entidad enemiga (el jugador). Su valor posicional en el Vector2 es menor a 40 en el eje "x" y "y". Para poder retornar True.
# Va a retornar false si no existe ningún valor valido en la variable _target_entity o si no cuimple con los requisitos para poder ser True. (El valor posicional de la entidad sea menor a la posición 40 en el eje "x" y "y"). 

func is_target_in_attack_range() -> bool:
	if not is_instance_valid(_target_entity):
		return false
	var offset: Vector2 = _target_entity.global_position - global_position
	return abs(offset.x) <= attack_range_x and abs(offset.y) <= vertical_tolerance

# Esta función se encarga de realizar las llamadas y modificaciones para iniciar el ataque de la entidad tras ser llamado.
# 1. Cambia el estado de la entidad a ATTACKING
# 2. La variable booleana _has_hit_in_this_attack lo va asignar como false. (Ya que todavia no ha atinado el ataque)
# Va a enviar la localización actual del

func _start_attack() -> void:
	_state = State.ATTACKING
	_has_hit_in_this_attack = false
	send_location_data.emit(_target_entity.global_position.x, global_position.x)
	attack_started.emit()

# Esta función se encarga de ejecutar y modificar las variables correspondientes para la finalización del ataque cuando es llamado.
# MODIFICACIONES QUE SIGUE:
# Crea una variable como comprabación si es que el estado del enemigo es Ataque atravez del Enum State (State.ATTACKING) (la variable creada se llama was_attacking). 
# Desactiva el Area de colisión de ataque de la entidad. Ya que el ataque ha finalizado
# Por ultimo hace una verificación con la variable creada (was_attacking). Para comprobar si su valor es True. Para enviar la señal de attack_ended y cambiar el estado actual de la entidad a  "READY". (Lo cual significa que esta listo para atacar).

func _finish_attack() -> void:
	var was_attacking: bool = _state == State.ATTACKING
	area_attack_detection.set_deferred("monitoring", false)
	_state = State.COOLDOWN
	if was_attacking == true:
		emit_signal("attack_ended");
		_state = State.READY

#  Esta función sirve para hacer la verificación atravez de una variable booleana llamada inside_hit_windown para determinar si desactivar la propiedad monitoring del area de detección de ataque. 
# ACCIONES QUE REALIZA:
# Realiza una verificación atravez de la _state y la animación reproducida en el momento dado por animation_sprite_2d. Para determinar si el enemigo se encuentra atacando en ese preciso momento.
# Si se da el caso va a hacer return ya que no puede interrumpir el suceso.
# Si la variable no se ejecuta va a crear una variable booleana para determinar en que momento frame de la animación de ataque reproducida por animation_sprite_2d. Va a devolver True. Si
# Si es que la animación todavia se sigue reproduciendo.
# En cambio si no es el caso va a devolver false.
# Atravez de esa variable va a asignar el valor para la propiedad monitoring de area_attack_detection-

func attack_area_verifier() -> void:
	if _state != State.ATTACKING or animation_sprite_2d.animation != ATTACK_ANIMATION:
		return
	var inside_hit_windown: bool = animation_sprite_2d.frame >= hit_frame_start and animation_sprite_2d.frame <= hit_frame_end
	area_attack_detection.set_deferred("monitoring", inside_hit_windown)

# Esta función detecta si es que el enemigo se encuentra dentro del area de detección de ataque. Para poder llamar a su metodo "received_damage". Con la cantidad de daño la cual se asigno a esta entidad. Además de asignar el valor de True a la variable _has_hit_in_this_attack.
# PARAMETROS:
# entity: CharacterBody2D -> la entidad la cual detecto el area de colisión.
# ACCIONES QUE REALIZA:
# Primero, atravez de un condicional verifica si es que la entidad acaba esta realizando un ataque a la entidad o si la entidad la cual detecto el area de colisión no se encuentra dentro del grupo global Characters_controlled_by_the_player. 
# Si el condicional se ejecuta va a retornar la función ya que en caso de que se ejecuta va a causar un error.
# Si no sucede el condicional va a verificar que la entidad tenga el metodo "received_damage". (este metodo sirve para que se ejecute la logica de perdida de vida desde el script de la entidad). 
# Si es el caso, va asignar con el valor TRUE a la variable _has_hit_in_this_attack (ya que acaba de golpear a la entidad). Y va a ejecutura el metodo received_damage de la entidad con el valor de daño asignado en este script.

func an_entity_has_just_entered_the_collision_range(entity: CharacterBody2D) -> void:
	if _has_hit_in_this_attack == true or not entity.is_in_group("Players"):
		return
	if entity.has_method("received_damage"):
		_has_hit_in_this_attack = true
		entity.received_damage(damage)
