extends Node

signal astra_invoked(caster_id: String, astra: AstraData)
signal astra_blocked(caster_id: String, astra_id: String, reason_hi: String)
signal narayanastra_surrender_required(active: bool)

var _astras: Dictionary = {}
var _used_single_use: Dictionary = {}

const ASTRA_PATHS: Array[String] = [
	"res://data/astras/brahmastra.tres",
	"res://data/astras/pashupatastra.tres",
	"res://data/astras/narayanastra.tres",
	"res://data/astras/agneyastra.tres",
	"res://data/astras/nagastra.tres",
	"res://data/astras/vasavi_shakti.tres",
]

func _ready() -> void:
	for path in ASTRA_PATHS:
		var a := load(path) as AstraData
		if a:
			_astras[a.astra_id] = a

func get_astra(astra_id: String) -> AstraData:
	return _astras.get(astra_id, null)

func can_invoke(caster: CharacterData, astra_id: String, current_prana: float, is_day17_wheel_sunk: bool = false) -> Dictionary:
	var astra := get_astra(astra_id)
	if astra == null:
		return {"ok": false, "reason_hi": "अज्ञात अस्त्र।"}
	if not caster.possessed_astra_ids.has(astra_id):
		return {"ok": false, "reason_hi": "यह अस्त्र इस योद्धा के पास नहीं है।"}
	if astra.locked_by_dharma_restraint:
		return {"ok": false, "reason_hi": "धर्म-मर्यादा के कारण %s का प्रयोग वर्जित है।" % astra.hindi_name}
	if astra.single_use_only and _used_single_use.get(caster.character_id + ":" + astra_id, false):
		return {"ok": false, "reason_hi": "%s का एकमात्र प्रयोग समाप्त हो चुका है।" % astra.hindi_name}
	if caster.character_id == "CHAR_KARNA" and astra_id == "ASTRA_BRAHMASTRA" and is_day17_wheel_sunk:
		return {"ok": false, "reason_hi": "परशुराम के शाप के कारण निर्णायक क्षण में ब्रह्मास्त्र का मंत्र विस्मृत हो गया!"}
	if current_prana < astra.prana_cost:
		return {"ok": false, "reason_hi": "अपर्याप्त प्राण-शक्ति।"}
	return {"ok": true, "reason_hi": ""}

func invoke_astra(caster: CharacterData, astra_id: String, origin: Vector3, direction: Vector3, parent_node: Node) -> AstraData:
	var astra := get_astra(astra_id)
	if astra == null:
		return null
	if astra.single_use_only:
		_used_single_use[caster.character_id + ":" + astra_id] = true

	# Cinematic slow-motion pulse per CINEMATIC_DIRECTION_GUIDE.md
	Engine.time_scale = 0.35
	get_tree().create_timer(0.45, true, false, true).timeout.connect(func(): Engine.time_scale = 1.0)

	_spawn_astra_vfx(astra, origin, direction, parent_node)
	astra_invoked.emit(caster.character_id, astra)
	if astra.requires_surrender_to_survive:
		narayanastra_surrender_required.emit(true)
	return astra

func _spawn_astra_vfx(astra: AstraData, origin: Vector3, direction: Vector3, parent_node: Node) -> void:
	var proj := Area3D.new()
	proj.position = origin + direction * 1.5
	var mesh_inst := MeshInstance3D.new()
	var sphere := SphereMesh.new()
	sphere.radius = 0.45
	sphere.height = 0.9
	var mat := StandardMaterial3D.new()
	mat.albedo_color = astra.vfx_primary_color
	mat.emission_enabled = true
	mat.emission = astra.vfx_primary_color
	mat.emission_energy_multiplier = 4.5
	sphere.material = mat
	mesh_inst.mesh = sphere
	proj.add_child(mesh_inst)

	var col := CollisionShape3D.new()
	var shape := SphereShape3D.new()
	shape.radius = 0.7
	col.shape = shape
	proj.add_child(col)

	var light := OmniLight3D.new()
	light.light_color = astra.vfx_primary_color
	light.light_energy = 5.0
	light.omni_range = 10.0
	proj.add_child(light)

	parent_node.add_child(proj)

	var tween := proj.create_tween()
	tween.tween_property(proj, "position", origin + direction * 45.0, 0.9)
	tween.tween_callback(proj.queue_free)
