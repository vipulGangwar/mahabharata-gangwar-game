extends Node3D

@onready var player_warrior: WarriorController3D = $PlayerWarrior
@onready var enemy_warrior: WarriorController3D = $EnemyWarrior
@onready var player_hp_bar: ProgressBar = $CanvasLayer/HUD/TopLeft/PlayerHP
@onready var player_prana_bar: ProgressBar = $CanvasLayer/HUD/TopLeft/PlayerPrana
@onready var enemy_hp_bar: ProgressBar = $CanvasLayer/HUD/TopRight/EnemyHP
@onready var status_label: Label = $CanvasLayer/HUD/StatusBanner
@onready var controls_label: Label = $CanvasLayer/HUD/ControlsHint

func _ready() -> void:
	var we := get_node_or_null("WorldEnvironment") as WorldEnvironment
	if we and we.environment:
		GraphicsPipeline.configure_aaa_environment(we.environment, true)
	var ground_mesh := get_node_or_null("BattlefieldGround/MeshInstance3D") as MeshInstance3D
	if ground_mesh:
		ground_mesh.material_override = GraphicsPipeline.create_procedural_pbr_material(
			Color(0.52, 0.38, 0.24), 0.85, 0.02, 0.04, 1.5, false
		)
	GraphicsPipeline.create_ember_particles(self, Color(1.0, 0.55, 0.2))

	var active := PerspectiveManager.active_character
	var is_karna := active != null and active.character_id == "CHAR_KARNA"

	if is_karna:
		player_warrior.character_data = load("res://data/characters/karna.tres")
		enemy_warrior.character_data = load("res://data/characters/arjuna.tres")
		player_warrior.is_wheel_sunk = true
		status_label.text = "दिवस 17: अङ्गराज कर्ण के रथ का चक्र धँस चुका है — अर्जुन से महासंग्राम!"
	else:
		player_warrior.character_data = active if active else load("res://data/characters/arjuna.tres")
		enemy_warrior.character_data = load("res://data/characters/karna.tres")
		status_label.text = "कुरुक्षेत्र दिवस 17: %s बनाम कर्ण!" % player_warrior.character_data.display_name_hi

	player_warrior.is_player_controlled = true
	player_warrior.enemy_target = enemy_warrior
	enemy_warrior.is_player_controlled = false
	enemy_warrior.enemy_target = player_warrior

	player_warrior._ready()
	enemy_warrior._ready()

	player_warrior.health_changed.connect(func(c, m): player_hp_bar.max_value = m; player_hp_bar.value = c)
	player_warrior.prana_changed.connect(func(c, m): player_prana_bar.max_value = m; player_prana_bar.value = c)
	enemy_warrior.health_changed.connect(func(c, m): enemy_hp_bar.max_value = m; enemy_hp_bar.value = c)
	player_warrior.status_message.connect(func(msg): status_label.text = msg)
	enemy_warrior.warrior_defeated.connect(_on_victory)
	player_warrior.warrior_defeated.connect(_on_defeat)

	controls_label.text = "WASD: चलें | Left Click: बाण | Q: दिव्यास्त्र | X: समर्पण (नारायणास्त्र रक्षा)"

func _on_victory(_defeated_id: String) -> void:
	TimelineManager.complete_current_event()
	status_label.text = "विजय! कुरुक्षेत्र का महासंग्राम पूर्ण हुआ। (ESC / Back दबाएँ)"

func _on_defeat(_defeated_id: String) -> void:
	status_label.text = "योद्धा रणभूमि में आहत हुआ। पुनः प्रयास करें।"

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/character_select.tscn")

func _on_move_pad(dir: Vector2) -> void:
	if player_warrior:
		player_warrior.virtual_move_input = dir

func _on_move_release() -> void:
	if player_warrior:
		player_warrior.virtual_move_input = Vector2.ZERO

func _on_mobile_attack_pressed() -> void:
	if player_warrior:
		player_warrior.mobile_attack_pressed()

func _on_mobile_astra_pressed() -> void:
	if player_warrior:
		player_warrior.mobile_astra_pressed()

func _on_mobile_surrender_down() -> void:
	if player_warrior:
		player_warrior.mobile_surrender_set(true)

func _on_mobile_surrender_up() -> void:
	if player_warrior:
		player_warrior.mobile_surrender_set(false)
