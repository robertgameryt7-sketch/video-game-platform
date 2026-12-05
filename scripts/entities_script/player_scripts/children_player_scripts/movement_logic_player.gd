extends Node2D

signal velocity_computed(velocity: Vector2)
signal send_calculated_jump(velocity: Vector2)
signal player_change_of_address_notice(player_direction_change: bool)

@onready var control_logic_player: Node = %ControlLogicPlayer

@export var speed: int = 100
@export var jump_strength: int = -200

func _ready() -> void:
	control_logic_player.movement_key_has_been_pressed.connect(send_movement)
	control_logic_player.jump_key_has_been_pressed.connect(get_player_jump)

# Esta función se encarga de calcular el nuevo movimiento del jugador atravez del eje x según el valor negativo o positivo del parametro el cual reciba.
#  PARAMETROS:
#  input_direction: Es el numero el cual indica la dirección en el eje x para el realizar el nuevo movimiento del jugador del manera horizontal. 
# ¿Como identificar hacia  donde se dirige?
# Si el valor es negativo entonces el jugador se dirige a la izquierda, si por el contrario el valor es positivo significa que va a la derecha.
# QUE REALIZA:
# Crea una variable para transformar el valor del parametro a un valor de tipo Vector. De esta manera el valor del parametro el cual define si va a ir a la izquierda o la derecha es una posición dentro del mundo.
# Ahora para poder mover 

func send_movement(input_direction: float) -> void:
	print("¿Acaba de llegar la función?")
	var transform_direction_to_vector: Vector2 = Vector2(input_direction, 0)
	var target_velocity: Vector2 = transform_direction_to_vector * speed
	velocity_computed.emit(target_velocity)
	activate_notify_player_address_change(input_direction)

func activate_notify_player_address_change(current_address_of_the_player: float):
	if current_address_of_the_player < 0:
		player_change_of_address_notice.emit(player_change_of_address_notice, true)
	else:
		player_change_of_address_notice.emit(player_change_of_address_notice, false)

func get_player_jump() -> void:
	var vector_jump_player: Vector2 = Vector2(0, jump_strength)
	send_calculated_jump.emit(vector_jump_player)
