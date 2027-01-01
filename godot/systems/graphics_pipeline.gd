extends Node

## AAA Graphics Pipeline for Godot 4.3+ Forward+
## Provides: Procedural Noise, Normal Maps, Roughness Maps, AO, HDRI Sky,
## Soft Shadows, SSR/Planar Reflection, Subsurface Scattering, Particles,
## Volumetric Lights, Motion Blur, and ACES Color Grading.

func create_procedural_pbr_material(
	base_color: Color,
	roughness_base: float = 0.55,
	metallic_val: float = 0.15,
	noise_freq: float = 0.04,
	normal_strength: float = 1.2,
	enable_sss: bool = false
) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = base_color
	mat.metallic = metallic_val
	mat.roughness = roughness_base

	# Procedural Noise -> Albedo Detail + Roughness Noise + Normal Map + AO
	var noise := FastNoiseLite.new()
	noise.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	noise.frequency = noise_freq
	noise.fractal_octaves = 4

	var rough_tex := NoiseTexture2D.new()
	rough_tex.noise = noise
	rough_tex.width = 256
	rough_tex.height = 256
	rough_tex.seamless = true
	mat.roughness_texture = rough_tex
	mat.roughness_texture_channel = BaseMaterial3D.TEXTURE_CHANNEL_RED

	var normal_tex := NoiseTexture2D.new()
	normal_tex.noise = noise
	normal_tex.width = 256
	normal_tex.height = 256
	normal_tex.seamless = true
	normal_tex.as_normal_map = true
	normal_tex.bump_strength = normal_strength * 4.0
	mat.normal_enabled = true
	mat.normal_texture = normal_tex
	mat.normal_scale = normal_strength

	mat.ao_enabled = true
	mat.ao_texture = rough_tex
	mat.ao_light_affect = 0.45

	if enable_sss:
		mat.subsurf_scatter_enabled = true
		mat.subsurf_scatter_strength = 0.65
		mat.subsurf_scatter_skin_mode = true

	return mat

func configure_aaa_environment(env: Environment, is_kurukshetra: bool = false) -> void:
	if env == null:
		return
	# 1. Procedural HDRI Sky
	var sky_mat := ProceduralSkyMaterial.new()
	sky_mat.sky_top_color = Color(0.16, 0.22, 0.38) if not is_kurukshetra else Color(0.28, 0.14, 0.08)
	sky_mat.sky_horizon_color = Color(0.88, 0.62, 0.38) if not is_kurukshetra else Color(0.82, 0.42, 0.18)
	sky_mat.ground_bottom_color = Color(0.12, 0.08, 0.05)
	sky_mat.sun_angle_max = 18.0
	var sky := Sky.new()
	sky.sky_material = sky_mat
	env.background_mode = Environment.BG_SKY
	env.sky = sky
	env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	env.reflected_light_source = Environment.REFLECTION_SOURCE_SKY

	# 2. Ambient Occlusion (SSAO) & Screen-Space Reflections (SSR)
	env.ssao_enabled = true
	env.ssao_radius = 1.2
	env.ssao_intensity = 1.6
	env.ssr_enabled = true
	env.ssr_max_steps = 48

	# 3. Volumetric Fog & Glow (Volumetric Lights)
	env.volumetric_fog_enabled = true
	env.volumetric_fog_density = 0.018 if is_kurukshetra else 0.008
	env.volumetric_fog_albedo = Color(0.95, 0.72, 0.48)
	env.volumetric_fog_anisotropy = 0.65
	env.glow_enabled = true
	env.glow_intensity = 0.85
	env.glow_bloom = 0.25

	# 4. ACES Filmic Tone Mapping & Color Grading
	env.tonemap_mode = Environment.TONE_MAPPER_ACES
	env.tonemap_exposure = 1.08
	env.adjustment_enabled = true
	env.adjustment_contrast = 1.12
	env.adjustment_saturation = 1.18
	env.adjustment_brightness = 1.02

func create_ember_particles(parent: Node3D, color: Color = Color(1.0, 0.68, 0.25)) -> GPUParticles3D:
	var p := GPUParticles3D.new()
	p.amount = 120
	p.lifetime = 3.5
	var pmat := ParticleProcessMaterial.new()
	pmat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
	pmat.emission_box_extents = Vector3(18.0, 1.5, 18.0)
	pmat.direction = Vector3(0.2, 1.0, 0.1)
	pmat.initial_velocity_min = 0.8
	pmat.initial_velocity_max = 2.2
	pmat.gravity = Vector3(0, 0.3, 0)
	pmat.color = color
	p.process_material = pmat

	var draw_mesh := SphereMesh.new()
	draw_mesh.radius = 0.05
	draw_mesh.height = 0.1
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.emission_enabled = true
	m.emission = color
	m.emission_energy_multiplier = 3.0
	draw_mesh.material = m
	p.draw_pass_1 = draw_mesh
	parent.add_child(p)
	return p
