extends Node2D

signal the_drone_explosion_animation_has_just_finished

@onready var animations_sprites_drone: AnimatedSprite2D = %AnimatedSprite2dDrone
@onready var life_system_enemies: Node2D = %LifeSystemEnemies
@onready var detection_logic_enemy: Node2D = %DetectionLogicEnemies

func _ready() -> void:
	detection_logic_enemy.connect("the_drone_is_going_to_explode", activate_drone_explosion_animation)
	life_system_enemies.connect("the_entity_has_just_died", activate_drone_explosion_animation)
	animations_sprites_drone.animation_finished.connect(animation_has_just_finished)

# Esta función se encarga de reproducir la animación de explosión del drone cuando  es llamada. Además de avisar cuando la animación de explosión haya finalizado.
# Va a emitir la señal de  "the_drone_explosion_animation_has_just_finished" para indicar que la explosión del drone acaba de finalizar.
# Esto sirve para indicar al script del characterBody2D de la entidad realiza el metodo qu

func activate_drone_explosion_animation() -> void:
	animations_sprites_drone.play("explosion_animation_drone")
	await animations_sprites_drone.animation_finished
	emit_signal("the_drone_explosion_animation_has_just_finished")

func animation_has_just_finished() -> void:
	if animations_sprites_drone.animation == "explosion_animation_drone":
		the_drone_explosion_animation_has_just_finished.emit()
