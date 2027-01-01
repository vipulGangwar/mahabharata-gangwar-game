class_name WeaponData
extends Resource

enum WeaponType { BOW, GADA, SPEAR, SWORD, CHAKRA, SHAKTI_DART }

@export var weapon_id: String = ""
@export var sanskrit_name: String = ""
@export var english_name: String = ""
@export var weapon_type: WeaponType = WeaponType.BOW
@export var wielder_id: String = ""
@export var base_damage: float = 45.0
@export var attack_range: float = 45.0
@export var draw_or_swing_time: float = 0.45
@export var infinite_ammunition: bool = false
@export_multiline var lore_description: String = ""
