class_name CharacterData
extends Resource

enum Allegiance { PANDAVA, KAURAVA, NEUTRAL_GURU, DIVINE }
enum CombatArchetype { ARCHER, MACE_WARRIOR, SPEAR_WARRIOR, SWORDSMAN, TACTICIAN_MYSTIC }

@export var character_id: String = ""
@export var display_name_en: String = ""
@export var display_name_hi: String = ""
@export var title_sanskrit: String = ""
@export var allegiance: Allegiance = Allegiance.PANDAVA
@export var archetype: CombatArchetype = CombatArchetype.ARCHER
@export var is_playable_campaign: bool = true

@export_group("Lore & Destiny")
@export_multiline var biography_hi: String = ""
@export_multiline var biography_en: String = ""
@export var family_lineage: String = ""
@export var gurus: PackedStringArray = []
@export_multiline var final_destiny: String = ""

@export_group("Combat & Arsenal")
@export var max_health: float = 1000.0
@export var max_prana: float = 100.0
@export var move_speed: float = 6.5
@export var primary_weapon_id: String = ""
@export var possessed_astra_ids: PackedStringArray = []
@export var actually_used_astra_ids: PackedStringArray = []

@export_group("Visual Identity (SP13 + CE)")
@export var primary_color: Color = Color(0.15, 0.25, 0.55)
@export var accent_gold_color: Color = Color(0.85, 0.68, 0.22)
@export var skin_tone: Color = Color(0.76, 0.56, 0.42)
@export var crown_style: String = "kirita"
@export var theme_leitmotif_id: String = ""
