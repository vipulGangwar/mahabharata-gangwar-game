class_name WarriorController3D
extends CharacterBody3D

signal health_changed(current: float, max_val: float)
signal prana_changed(current: float, max_val: float)
signal warrior_defeated(character_id: String)
signal status_message(msg_hi: String)

@export var character_data: CharacterData
@export var is_player_controlled: bool = false
@export var enemy_target: WarriorController3D

var current_health: float = 1000.0
var current_prana: float = 100.0
var selected_astra_index: int = 0
var is_surrendering: bool = false
var is_wheel_sunk: bool = false
var virtual_move_input: Vector2 = Vector2.ZERO
var _ai_attack_timer: float = 2.0

@onready var spring_arm: SpringArm3D = $SpringArm3D
@onready var aim_ray: RayCast3D = $AimRayCast3D
@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D
@onready var anim_player: AnimationPlayer = $AnimationPlayer
@onready var visual_root: Node3D = $VisualRoot

const GRAVITY: float = 18.0

func _ready() -> void:
	if character_data:
		current_health = character_data.max_health
		current_prana = character_data.max_prana
		_apply_character_visuals()
	if spring_arm:
		spring_arm.top_level = false
	if not is_player_controlled and spring_arm:
		var cam := spring_arm.get_node_or_null("Camera3D") as Camera3D
		if cam:
			cam.current = false

func _apply_character_visuals() -> void:
	if not visual_root or not character_data:
		return
	var body_mesh := visual_root.get_node_or_null("TorsoMesh") as MeshInstance3D
	if body_mesh:
		body_mesh.material_override = GraphicsPipeline.create_procedural_pbr_material(
			character_data.primary_color, 0.45, 0.25, 0.05, 1.1, false
		)
	var head_mesh := visual_root.get_node_or_null("HeadMesh") as MeshInstance3D
	if head_mesh:
		head_mesh.material_override = GraphicsPipeline.create_procedural_pbr_material(
			character_data.skin_tone, 0.55, 0.0, 0.08, 0.4, true
		)
	var crown_mesh := visual_root.get_node_or_null("CrownMesh") as MeshInstance3D
	if crown_mesh:
		crown_mesh.material_override = GraphicsPipeline.create_procedural_pbr_material(
			character_data.accent_gold_color, 0.22, 0.88, 0.07, 0.8, false
		)

func _physics_process(delta: float) -> void:
	if current_health <= 0.0:
		return
	current_prana = min(current_prana + 6.0 * delta, character_data.max_prana if character_data else 100.0)
	prana_changed.emit(current_prana, character_data.max_prana if character_data else 100.0)

	if not is_on_floor():
		velocity.y -= GRAVITY * delta

	if is_player_controlled:
		_process_player_input(delta)
	else:
		_process_ai(delta)

	move_and_slide()

func _process_player_input(_delta: float) -> void:
	if Input.is_action_pressed("surrender_narayanastra"):
		is_surrendering = true
	if is_surrendering:
		velocity.x = 0.0
		velocity.z = 0.0
		return

	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	if virtual_move_input.length() > 0.05:
		input_dir = virtual_move_input
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	var spd := character_data.move_speed if character_data else 6.5
	if direction:
		velocity.x = direction.x * spd
		velocity.z = direction.z * spd
	else:
		velocity.x = move_toward(velocity.x, 0, spd)
		velocity.z = move_toward(velocity.z, 0, spd)

	if Input.is_action_just_pressed("primary_attack"):
		_fire_conventional_arrow()
	if Input.is_action_just_pressed("invoke_astra"):
		_try_invoke_selected_astra()

func mobile_attack_pressed() -> void:
	if is_player_controlled and current_health > 0.0:
		_fire_conventional_arrow()

func mobile_astra_pressed() -> void:
	if is_player_controlled and current_health > 0.0:
		_try_invoke_selected_astra()

func mobile_surrender_set(active: bool) -> void:
	is_surrendering = active

func _process_ai(delta: float) -> void:
	if enemy_target == null or enemy_target.current_health <= 0.0:
		return
	look_at(Vector3(enemy_target.global_position.x, global_position.y, enemy_target.global_position.z), Vector3.UP)
	var dist := global_position.distance_to(enemy_target.global_position)
	if dist > 18.0 and nav_agent:
		nav_agent.target_position = enemy_target.global_position
		var next_pos := nav_agent.get_next_path_position()
		var dir := (next_pos - global_position).normalized()
		var spd := (character_data.move_speed * 0.75) if character_data else 4.5
		velocity.x = dir.x * spd
		velocity.z = dir.z * spd
	else:
		velocity.x = move_toward(velocity.x, 0, 5.0)
		velocity.z = move_toward(velocity.z, 0, 5.0)

	_ai_attack_timer -= delta
	if _ai_attack_timer <= 0.0:
		_ai_attack_timer = 2.6
		if character_data and not character_data.actually_used_astra_ids.is_empty() and randf() < 0.35:
			_try_invoke_selected_astra()
		else:
			_fire_conventional_arrow()

func _fire_conventional_arrow() -> void:
	if anim_player and anim_player.has_animation("bow_shoot"):
		anim_player.play("bow_shoot")
	var forward := -global_transform.basis.z.normalized()
	if aim_ray and aim_ray.is_colliding():
		var hit := aim_ray.get_collider()
		if hit is WarriorController3D and hit != self:
			hit.take_damage(45.0)
	elif enemy_target and global_position.distance_to(enemy_target.global_position) < 42.0:
		enemy_target.take_damage(35.0)

func _try_invoke_selected_astra() -> void:
	if not character_data or character_data.possessed_astra_ids.is_empty():
		return
	var astra_id: String = character_data.possessed_astra_ids[selected_astra_index % character_data.possessed_astra_ids.size()]
	var check := AstraSystem.can_invoke(character_data, astra_id, current_prana, is_wheel_sunk)
	if not check["ok"]:
		status_message.emit(check["reason_hi"])
		return
	var astra := AstraSystem.invoke_astra(character_data, astra_id, global_position + Vector3(0, 1.4, 0), -global_transform.basis.z.normalized(), get_parent())
	if astra:
		current_prana -= astra.prana_cost
		status_message.emit("%s का संधान!" % astra.hindi_name)
		if enemy_target:
			enemy_target.take_damage(astra.base_damage * 0.6)

func take_damage(amount: float) -> void:
	current_health = max(0.0, current_health - amount)
	health_changed.emit(current_health, character_data.max_health if character_data else 1000.0)
	if current_health <= 0.0:
		warrior_defeated.emit(character_data.character_id if character_data else "UNKNOWN")
