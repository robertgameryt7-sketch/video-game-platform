extends EnemiesLogicParentScript


@onready var animation_logic_drone_script: Node2D = %AnimationLogicDrone
@onready var movement_logic_enemy: Node2D = %MovementLogicEnemies

func _ready() -> void:
	super()
	animation_logic_drone_script.connect("the_drone_explosion_animation_has_just_finished", destroy_drone_after_the_explosion_animation)

# Esta función se dedica a realizar el metodo "queue_free". Para desaparecer a la entidad para que ya no realice sus funciones programadas. En otras palabras acaba de morir.
func destroy_drone_after_the_explosion_animation() -> void:
	queue_free()
