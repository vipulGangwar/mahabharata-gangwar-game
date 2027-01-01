# GAME_ARCHITECTURE.md

> **Engine:** Godot Engine 4.3+ (GDScript 2.x, Forward+ 3D Renderer)  
> **3D Pipeline:** Blender (`tools/blender/`) -> `.glb` PBR assets + Procedural 3D fallback rigs in Godot so every scene runs immediately.

## 1. Architectural Principles
1. **True 3D RPG:** All characters use `CharacterBody3D` + `Skeleton3D` + `AnimationPlayer`/`AnimationTree` + `NavigationAgent3D` + `RayCast3D`/`Area3D` hitboxes. No 2.5D side-scrolling.
2. **Data-Driven `Resource` Layer (`res://resources/`):**
   - `CharacterData` (`character_data.gd`): Identity, allegiance, biography, Parva availability, weapons, Astras, base combat stats, visual palette.
   - `AstraData` (`astra_data.gd`): Sanskrit/Hindi/English names, deity, *possessed vs used* flags, Dharma/Prana cost, counter rules, VFX color & behavior type.
   - `WeaponData` (`weapon_data.gd`): Bow, Gada, Sword, Spear, Chakra parameters, damage, range, draw speed.
   - `TimelineEventData` (`timeline_event_data.gd`): Canonical `EVT_XXX` node, Parva, location, and per-character perspective scripts (`PerspectiveEntry`).
3. **Single Canonical Timeline (`TimelineManager` + `PerspectiveManager`):**
   - Events (`EVT_001`–`EVT_029`) are stored once as canonical nodes.
   - Switching the active protagonist (`Arjuna`, `Karna`, `Bhishma`, `Duryodhana`, `Draupadi`, etc.) dynamically loads that character's perspective, Hindi dialogue, camera framing, and objective within the shared event without duplicating story logic.
4. **Research-Driven Combat (`CombatSystem` + `AstraSystem`):**
   - Distinct weapon archetypes: Archery (`Gandiva`/`Vijaya` draw-tension + `RayCast3D` ballistic arrows), Mace (`Gada` heavy stamina/poise), Spear, Sword.
   - Scriptural Astra rules: e.g., `Narayanastra` scales damage if the target resists and requires `surrender_narayanastra` (`X`) to survive; `Pashupatastra` is locked behind narrative restraint; `Vasavi Shakti` is single-use.

## 2. Directory Layout (`godot/`)
- `res://resources/` — Custom `Resource` class definitions (`class_name`).
- `res://data/` — `.tres` instances for characters, Astras, weapons, and canonical events.
- `res://systems/` — Autoload singletons (`TimelineManager`, `PerspectiveManager`, `AstraSystem`, `AudioDirector`).
- `res://scenes/ui/` — Main menu, 3D Character Selection (`character_select.tscn`), HUD, Dialogue/Shloka overlay.
- `res://scenes/environments/` — 3D Hastinapura Sabha (`dyuta_sabha.tscn`) & Kurukshetra Battlefield (`kurukshetra_day17.tscn`).
- `res://scenes/characters/` — 3D Warrior rig (`warrior_3d.tscn`) with `CharacterBody3D`, `Skeleton3D`, `AnimationPlayer`, `SpringArm3D`, `NavigationAgent3D`.
