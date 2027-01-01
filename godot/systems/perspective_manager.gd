extends Node

signal character_selected(character: CharacterData)

var roster: Array[CharacterData] = []
var active_character: CharacterData = null

const CHARACTER_PATHS: Array[String] = [
	"res://data/characters/arjuna.tres",
	"res://data/characters/karna.tres",
	"res://data/characters/bhishma.tres",
	"res://data/characters/duryodhana.tres",
	"res://data/characters/draupadi.tres",
]

func _ready() -> void:
	for path in CHARACTER_PATHS:
		var ch := load(path) as CharacterData
		if ch:
			roster.append(ch)
	if not roster.is_empty():
		active_character = roster[0]

func select_character_by_id(char_id: String) -> void:
	for ch in roster:
		if ch.character_id == char_id:
			active_character = ch
			character_selected.emit(ch)
			AudioDirector.play_leitmotif(ch.theme_leitmotif_id)
			return

func get_active_character_id() -> String:
	return active_character.character_id if active_character else "CHAR_ARJUNA"
