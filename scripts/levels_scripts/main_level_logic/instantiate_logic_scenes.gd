extends Node2D

@onready var scene_player: CharacterBody2D = %Player
@onready var proyectiles_container: Node2D = %Proyectiles
@onready var bullet_location = preload("res://Scenes/Proyectiles/bullet_children/bullet_thrown_fire.tscn")

func _ready() -> void:
	scene_player.player_just_fired_a_bullet.connect(player_launched_an_attack)

# Esta función se encarga de instanciar una escena de bala en el nivel ante el aviso de la señal del script del jugador "player_just_fired_a_bullet".
# PARAMETROS:
# pos: Posición actual en al cual se encuentra el jugador.
# dir: Dirección en la cual el jugador acaba de disparar la bala
# ¿QUE REALIZA ESTA FUCCIÓN?
# La función primero  crea una variable "instance_bullet" donde instancia la variable bullet_location asignandola como de tipo nodo Area2D.
# Luego dentro del nodo del nivel  "Proyectiles" agrega la instancia de la bala como un hijo.
# Por ultimo

func player_launched_an_attack(pos: Vector2, dir: Vector2) -> void:
	var instance_bullet = bullet_location.instantiate() as Area2D
	proyectiles_container.add_child(instance_bullet)
	instance_bullet.start_shot(pos, dir)
