extends Node2D


@warning_ignore("unused_signal")
signal an_animation_of_the_player_will_be_performed

@onready var animation_player: AnimationPlayer = $"../../SpritesPlayer/AnimationPlayer"

@onready var sprite_legs_player: Sprite2D = $"../../SpritesPlayer/SpritesLegsPlayer"

@onready var move_logic_player_script: Node2D = %MoveLogicPlayer

@onready var script_parent_of_the_player: CharacterBody2D = $"../.."

@onready var attack_logic_player_script: Node2D = %AttackLogicPlayer

@onready var sprite_torso_player: Sprite2D = $"../../SpritesPlayer/SpritesTorsoPlayer"

const aiming_torso_direction_player_sprites = {
	Vector2i(1,0):   0,
	Vector2i(1,1):   1,
	Vector2i(0, 1):  2,
	Vector2i(-1, 1): 3,
	Vector2i(-1, 0): 4,
	Vector2i(-1,-1): 5,
	Vector2i(0, -1): 6,
	Vector2i(1, -1): 7,
}

func _ready() -> void:
	move_logic_player_script.connect("player_change_of_address_notice",  change_the_direction_the_player_2d_leg_sprite_is_facing)
	script_parent_of_the_player.connect("new_player_animation_due_to_movement_change", change_the_player_animation)
	attack_logic_player_script.connect("send_player_aiming_direction", change_direction_of_fire_aiming_player_torso)

func change_the_player_animation(player_animation_changed: String, pos: Vector2) -> void: 
	var current_player_position = pos
	if player_animation_changed == "Walk":
		animation_player.current_animation = player_animation_changed
		if current_player_position.x < 0:
			sprite_legs_player.flip_h = true
	elif player_animation_changed == "Jump":
		animation_player.current_animation = player_animation_changed
	else:
		animation_player.current_animation = player_animation_changed

func change_the_direction_the_player_2d_leg_sprite_is_facing(player_direction_change: bool) -> void:
	if player_direction_change == true:
		sprite_legs_player.flip_h = true
	elif player_direction_change == false:
		sprite_legs_player.flip_h = false

func change_direction_of_fire_aiming_player_torso(pointing_direction: Vector2i) -> void:
	sprite_torso_player.frame = aiming_torso_direction_player_sprites[pointing_direction]

#func transform_properties_of_the_bullet_when_launched():
	#var tween = create_tween()
	#tween.tween_property(bullet_thrown, "scale", Vector2(0, 0), 0.2)
	#tween.tween_property(bullet_thrown, "scale", Vector2(1, 1), 0.3)
