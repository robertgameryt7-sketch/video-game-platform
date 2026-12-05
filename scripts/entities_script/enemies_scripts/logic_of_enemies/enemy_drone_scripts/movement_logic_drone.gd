extends MovementLogicEnemies


func _ready() -> void:
	super()
	detection_logic_enemy.the_drone_is_going_to_explode.connect(stop_enemy_movement)

func _physics_process(_delta: float) -> void:
	send_the_enemy_movement_towards_the_encountered_entity()


func send_the_enemy_movement_towards_the_encountered_entity() -> void:
	if target_entity != null and is_instance_valid(target_entity):
		var direction: Vector2 = (target_entity.global_position - global_position).normalized()
		new_movement = direction * speed_of_the_enemy 
		send_movement_to_the_enemy(new_movement)
