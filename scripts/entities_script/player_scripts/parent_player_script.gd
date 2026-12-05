extends CharacterBody2D

signal player_just_fired_a_bullet(pos: Vector2, dir: Vector2)
signal new_player_animation_due_to_movement_change(new_animation: String, pos: Vector2)

@onready var move_logic_player: Node2D = %MoveLogicPlayer
@onready var gravity_logic_player_script: Node2D = %GravitySystemPlayer
@onready var attack_logic_player_script: Node2D = %AttackLogicPlayer
@onready var lifes_logic_player: Node2D = $ %LifeSystemPlayer

var previous_player_position: Vector2

func _ready() -> void:
	move_logic_player.velocity_computed.connect(move_the_player)
	move_logic_player.send_calculated_jump.connect(get_player_jump)
	gravity_logic_player_script.apply_gravity_player.connect(apply_gravity_player)
	attack_logic_player_script.attack_warning_from_player.connect(warn_player_just_launched_a_bullet)
	lifes_logic_player.connect("the_entity_has_just_died", player_just_died)

func _physics_process(_delta: float) -> void:
	move_and_slide()
	player_movement_observer()

# Respuestas acercas del movimiento del jugador de parte de los scripts de parent_player_script
func move_the_player(target_velocity) -> void:
	velocity.x = target_velocity.x

func get_player_jump(vector_jump_player) -> void:
	if not is_on_floor():
		return
	velocity.y = vector_jump_player.y

func apply_gravity_player(gravity) -> void:
	velocity.y += gravity.y 

# Función dedicada a observar los movimientos del jugador para ordenar a sus hijso a realizar sus respectivas responsabilidades
func player_movement_observer():
	if previous_player_position.x != position.x:
		new_player_animation_due_to_movement_change.emit("Walk", position)
		previous_player_position.x = position.x
	else:
		new_player_animation_due_to_movement_change.emit("Idle", position)
	if not is_on_floor():
		new_player_animation_due_to_movement_change.emit("Jump", position) 

# Esta función se dedica a realzar una señal donde avisa a todos scripts que el "jugador acaba de lanzar una bala" enviado la posición actual del jugador y la posición actual del mouse del jugador. 
# ¿QUE ACCIONES REALIZA LA FUNCIÓN?:
# Realiza una variable la cual obtiene la posición local mouse y lo normaliza para obtener unicamente la dirección
# Para luego enviar la señal  "player_just_fired_a_bullet" con la posición actual del jugador y la dirección del mouse

func warn_player_just_launched_a_bullet() -> void:
	var current_mouse_address: Vector2 = get_local_mouse_position().normalized()
	player_just_fired_a_bullet.emit(position, current_mouse_address)

# Esta función se encarga de llamar a la función "take_damage" del script lifes_logic_player para recibir el daño de parte de una circunstancia dentro del nivel atravez del parametro "amount":
# PARAMETRO: 
# Amount: Cantidad de daño recibida y lista para su utilidad

func received_damage(amount: int) -> void:
	lifes_logic_player.take_damage(amount)

func player_just_died() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
