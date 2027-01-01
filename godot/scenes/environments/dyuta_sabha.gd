extends Node3D

@onready var title_label: Label = $CanvasLayer/DialoguePanel/VBox/EventTitle
@onready var objective_label: Label = $CanvasLayer/DialoguePanel/VBox/ObjectiveLabel
@onready var speaker_label: Label = $CanvasLayer/DialoguePanel/VBox/SpeakerLabel
@onready var line_label: Label = $CanvasLayer/DialoguePanel/VBox/LineLabel
@onready var next_button: Button = $CanvasLayer/DialoguePanel/VBox/Buttons/NextButton
@onready var cam: Camera3D = $SabhaCamera3D

var _lines: Array = []
var _line_idx: int = 0

func _ready() -> void:
	var we := get_node_or_null("WorldEnvironment") as WorldEnvironment
	if we and we.environment:
		GraphicsPipeline.configure_aaa_environment(we.environment, false)
	var floor_mesh := get_node_or_null("SabhaFloor") as MeshInstance3D
	if floor_mesh:
		floor_mesh.material_override = GraphicsPipeline.create_procedural_pbr_material(
			Color(0.68, 0.58, 0.46), 0.14, 0.2, 0.03, 0.6, false
		)
	GraphicsPipeline.create_ember_particles(self, Color(1.0, 0.78, 0.35))

	var evt := TimelineManager.get_event("EVT_015")
	if evt == null:
		return
	var char_id := PerspectiveManager.get_active_character_id()
	var persp: Dictionary = evt.perspectives.get(char_id, {})
	if persp.is_empty():
		persp = evt.perspectives.get("CHAR_DRAUPADI", {})
	title_label.text = "%s (%s)" % [evt.title_hi, PerspectiveManager.active_character.display_name_hi]
	objective_label.text = "उद्देश्य: %s\n%s" % [persp.get("objective_hi", ""), persp.get("perspective_summary_hi", "")]
	_lines = persp.get("lines", [])
	_show_line()

func _show_line() -> void:
	if _line_idx < _lines.size():
		var item: Dictionary = _lines[_line_idx]
		speaker_label.text = item.get("speaker", "")
		line_label.text = item.get("text", "")
	else:
		speaker_label.text = "अध्यात्म-परिणाम (Canonical Outcome)"
		line_label.text = "पाण्डवों को 12 वर्ष वनवास तथा 1 वर्ष अज्ञातवास का दण्ड प्राप्त हुआ।"
		next_button.text = "कुरुक्षेत्र दिवस 17 पर जाएँ (EVT_022)"

func _on_next_pressed() -> void:
	if _line_idx < _lines.size():
		_line_idx += 1
		if cam:
			cam.position.x = lerp(cam.position.x, -1.2 if _line_idx % 2 == 1 else 1.2, 0.7)
		_show_line()
	else:
		TimelineManager.complete_current_event()
		TimelineManager.start_event("EVT_022")

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/character_select.tscn")
