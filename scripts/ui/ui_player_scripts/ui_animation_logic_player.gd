extends Control

@onready var sprite_marker_ui_player : Sprite2D = $"../../AimMarker"
@onready var attack_logic_player_scripts :Node2D = $"../../../ScriptsPlayer/AttackLogicPlayer"

@export var speed_of_the_marker: int 

func _ready() -> void:
	attack_logic_player_scripts.connect("attack_warning_from_player", update_aim_marker_animation_for_player_shot)

func _process(_delta: float) -> void:
	orient_the_direction_of_the_marker_ui_player()

# Esta función se dedica a orientar el marcador de disparó del jugador.
# ¿COMO LO REALIZA?:
#  Obtiene la posición actual de del sprite del marcador.
# Para luego igualar con la locación local del mouse normalizada con el metodo ".normalized()".
# Para luego multiplicarlo con la variable "speed_of_the_marker". La cual asigna la velocidad en la cual tan rapido se va a mover el marcador.

func orient_the_direction_of_the_marker_ui_player() -> void:
	sprite_marker_ui_player.position = get_local_mouse_position().normalized() * speed_of_the_marker


func update_aim_marker_animation_for_player_shot() -> void:
	var tween = create_tween()
	tween.tween_property(sprite_marker_ui_player, "scale", Vector2(0.1, 0.1), 0.2)
	tween.tween_property(sprite_marker_ui_player, "scale", Vector2(0.5, 0.5), 0.4)
