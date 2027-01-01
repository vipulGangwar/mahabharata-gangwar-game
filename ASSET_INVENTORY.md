# ASSET_INVENTORY.md

| Asset Path | Type | Status | Notes |
|---|---|---|---|
| `godot/project.godot` | Engine Config | Complete | Godot 4.3 Forward+, 4 Autoloads, InputMap |
| `godot/icon.svg` | Icon | Complete | Original Sudarshana-inspired vector emblem |
| `godot/resources/*.gd` | GDScript `Resource` | Complete | `CharacterData`, `AstraData`, `WeaponData`, `TimelineEventData` |
| `godot/data/characters/*.tres` | Character Data | Complete | Arjuna, Karna, Bhishma, Duryodhana, Draupadi |
| `godot/data/astras/*.tres` | Astra Data | Complete | Brahmastra, Pashupatastra, Narayanastra, Agneyastra, Nagastra, Vasavi Shakti |
| `godot/data/events/*.tres` | Event Data | Complete | `EVT_015` (Dyuta Sabha), `EVT_022` (Kurukshetra Day 17) |
| `godot/systems/*.gd` | Autoloads | Complete | `TimelineManager`, `PerspectiveManager`, `AstraSystem`, `AudioDirector` |
| `godot/scenes/characters/warrior_3d.tscn` | 3D Rig Prefab | Complete | `CharacterBody3D` + procedural PBR + `Skeleton3D` + `SpringArm3D` + `NavigationAgent3D` |
| `godot/scenes/ui/main_menu.tscn` | UI Scene | Complete | Mangalacharana shloka + launch flow |
| `godot/scenes/ui/character_select.tscn` | 3D Turntable UI | Complete | Live 3D rotating hero preview + lore/Astra viewer |
| `godot/scenes/environments/dyuta_sabha.tscn` | 3D Narrative Scene | Complete | Hastinapura Sabha + multi-perspective dialogue |
| `godot/scenes/combat/kurukshetra_day17.tscn` | 3D Combat Slice | Complete | Arjuna vs Karna 3D arena + Astra VFX + Karna wheel-sunk curse |
| `tools/blender/generate_mahabharata_assets.py` | Blender Pipeline | Complete | Procedural `.glb` exporter for `wpn_gandiva.glb` and `wpn_gada.glb` |
