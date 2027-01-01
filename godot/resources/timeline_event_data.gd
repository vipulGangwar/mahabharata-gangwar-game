class_name TimelineEventData
extends Resource

@export var event_id: String = ""
@export var parva_number: int = 1
@export var parva_name: String = ""
@export var title_en: String = ""
@export var title_hi: String = ""
@export var location_id: String = ""
@export var canonical_outcome: String = ""
@export var scene_path: String = ""

## Dictionary mapping character_id -> Dictionary with keys:
## "objective_hi": String, "perspective_summary_hi": String, "lines": Array[Dictionary]
@export var perspectives: Dictionary = {}
