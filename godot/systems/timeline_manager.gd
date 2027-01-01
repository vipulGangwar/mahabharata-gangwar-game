extends Node

signal event_started(event_data: TimelineEventData, perspective: Dictionary)
signal event_completed(event_id: String)

var _events: Dictionary = {}
var completed_events: PackedStringArray = []
var current_event: TimelineEventData = null

const EVENT_PATHS: Array[String] = [
	"res://data/events/evt_015_dyuta_sabha.tres",
	"res://data/events/evt_022_kurukshetra_day17.tres",
]

func _ready() -> void:
	for path in EVENT_PATHS:
		var res := load(path) as TimelineEventData
		if res:
			_events[res.event_id] = res

func get_event(event_id: String) -> TimelineEventData:
	return _events.get(event_id, null)

func start_event(event_id: String) -> void:
	var evt := get_event(event_id)
	if evt == null:
		push_warning("TimelineManager: Unknown event_id: " + event_id)
		return
	current_event = evt
	var active_id := PerspectiveManager.get_active_character_id()
	var perspective: Dictionary = evt.perspectives.get(active_id, {})
	if perspective.is_empty() and not evt.perspectives.is_empty():
		var first_key: String = evt.perspectives.keys()[0]
		perspective = evt.perspectives[first_key]
	event_started.emit(evt, perspective)
	if evt.scene_path != "":
		get_tree().change_scene_to_file(evt.scene_path)

func complete_current_event() -> void:
	if current_event and not completed_events.has(current_event.event_id):
		completed_events.append(current_event.event_id)
		event_completed.emit(current_event.event_id)
