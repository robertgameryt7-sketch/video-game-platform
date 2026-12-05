extends EnemiesLogicParentScript

@onready var attack_logic_nagonford_script: Node2D = %AttackLogicNagonFord
@onready var animation_logic_nagonford: Node2D = %MainAnimationLogic

func _ready() -> void:
	super()
	animation_logic_nagonford.connect("death_animation_finish", the_death_animation_has_just_finished)

func receive_the_gravity_logic_data(applied_gravity: Vector2) -> void:
	velocity.y += applied_gravity.y


func the_death_animation_has_just_finished() -> void:
	queue_free()
