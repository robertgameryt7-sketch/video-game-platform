extends Node2D
class_name MainAnimationLogicBullet

@onready var animated_sprite_bullet_2d: AnimatedSprite2D = %AnimatedSpriteBullet2D

@export var new_animation_scale: float = 1.2

# Esta función se encarga de realizar una animación con un tween donde modificamos la propiedad de escala en un tiempo de 0.2s.
# ¿QUE REALIZA?
# Primero crea un Tween atravez de una variable
# Luego atravez de ese tween realiza el metodo tween_property donde modifica la misma propiedad de escala del nodo principal en un valor de un vector de 1.2 en un tiempo de 0.2s

func transform_properties_of_the_bullet_when_launched() -> void:
	var original_scale = animated_sprite_bullet_2d.scale
	var tween = create_tween()
	tween.tween_property(animated_sprite_bullet_2d, "scale", original_scale * new_animation_scale, 0.2)
