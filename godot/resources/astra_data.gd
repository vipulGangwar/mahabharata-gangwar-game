class_name AstraData
extends Resource

enum AstraBehavior {
	BEAM_CLASH,        # Brahmastra / Brahmashirastra
	COSMIC_LOCKED,     # Pashupatastra (held back in Kurukshetra)
	RAIN_OF_MISSILES,  # Narayanastra (requires surrender to neutralize)
	ELEMENTAL_FIRE,    # Agneyastra
	ELEMENTAL_WATER,   # Varunastra
	ELEMENTAL_WIND,    # Vayavyastra
	SERPENT_HOMING,    # Nagastra
	SINGLE_USE_DART    # Vasavi Shakti
}

@export var astra_id: String = ""
@export var sanskrit_name: String = ""
@export var hindi_name: String = ""
@export var english_name: String = ""
@export var associated_deity: String = ""
@export var behavior: AstraBehavior = AstraBehavior.BEAM_CLASH

@export_group("Scriptural Rules [CE]")
@export var possessed_by: PackedStringArray = []
@export var actually_used_by: PackedStringArray = []
@export var counter_astra_ids: PackedStringArray = []
@export var requires_surrender_to_survive: bool = false
@export var single_use_only: bool = false
@export var locked_by_dharma_restraint: bool = false
@export_multiline var scriptural_note: String = ""

@export_group("Gameplay & VFX")
@export var prana_cost: float = 40.0
@export var base_damage: float = 220.0
@export var cooldown_sec: float = 12.0
@export var vfx_primary_color: Color = Color(1.0, 0.85, 0.25)
@export var vfx_secondary_color: Color = Color(1.0, 0.45, 0.1)
@export var invocation_shloka_id: String = ""
