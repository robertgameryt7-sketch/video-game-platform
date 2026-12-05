class_name BulletData
extends Resource

@export var name_bullet: String = "Bullet"
@export var icon: Texture2D
@export var bullet_scene: PackedScene
@export var impact_damage: int = 0  
@export var status_effects: Array[StatusEffectData] = []
