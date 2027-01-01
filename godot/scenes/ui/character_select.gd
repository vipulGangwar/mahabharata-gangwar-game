extends Node3D

@onready var roster_list: VBoxContainer = $CanvasLayer/UI/LeftPanel/RosterList
@onready var name_label: Label = $CanvasLayer/UI/RightPanel/VBox/NameLabel
@onready var title_label: Label = $CanvasLayer/UI/RightPanel/VBox/TitleLabel
@onready var bio_label: Label = $CanvasLayer/UI/RightPanel/VBox/BioLabel
@onready var astra_label: Label = $CanvasLayer/UI/RightPanel/VBox/AstraLabel
@onready var destiny_label: Label = $CanvasLayer/UI/RightPanel/VBox/DestinyLabel
@onready var turntable_pivot: Node3D = $TurntablePivot
@onready var preview_warrior: WarriorController3D = $TurntablePivot/PreviewWarrior

func _ready() -> void:
	for ch in PerspectiveManager.roster:
		var btn := Button.new()
		btn.text = "%s (%s)" % [ch.display_name_hi, ch.display_name_en]
		btn.custom_minimum_size = Vector2(0, 44)
		btn.pressed.connect(func(): _select_char(ch.character_id))
		roster_list.add_child(btn)
	if PerspectiveManager.active_character:
		_refresh_details(PerspectiveManager.active_character)

func _process(delta: float) -> void:
	if turntable_pivot:
		turntable_pivot.rotate_y(0.45 * delta)

func _select_char(char_id: String) -> void:
	PerspectiveManager.select_character_by_id(char_id)
	_refresh_details(PerspectiveManager.active_character)

func _refresh_details(ch: CharacterData) -> void:
	if ch == null:
		return
	name_label.text = "%s — %s" % [ch.display_name_hi, ch.display_name_en]
	title_label.text = ch.title_sanskrit
	bio_label.text = "%s\n\nवंश: %s\nगुरु: %s" % [ch.biography_hi, ch.family_lineage, ", ".join(ch.gurus)]
	var possessed := ", ".join(ch.possessed_astra_ids) if not ch.possessed_astra_ids.is_empty() else "कोई दिव्यास्त्र नहीं"
	var used := ", ".join(ch.actually_used_astra_ids) if not ch.actually_used_astra_ids.is_empty() else "कोई नहीं"
	astra_label.text = "प्राप्त अस्त्र: %s\nयुद्ध में प्रयुक्त: %s" % [possessed, used]
	destiny_label.text = "अन्तिम गति: %s" % ch.final_destiny
	if preview_warrior:
		preview_warrior.character_data = ch
		preview_warrior._apply_character_visuals()

func _on_launch_sabha_pressed() -> void:
	TimelineManager.start_event("EVT_015")

func _on_launch_war_pressed() -> void:
	TimelineManager.start_event("EVT_022")
