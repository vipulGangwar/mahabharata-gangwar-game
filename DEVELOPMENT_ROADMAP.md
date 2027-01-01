# DEVELOPMENT_ROADMAP.md

## Phase 4: Core Godot 4.x Architecture (Immediate Next Step)
- Initialize `project.godot` (Godot 4.x, Forward+ 3D renderer, Hindi/Devanagari font support).
- Build `GAME_ARCHITECTURE.md` and modular folder structure:
  - `res://data/` (`Resource` definitions: `CharacterData`, `AstraData`, `WeaponData`, `TimelineEventData`, `VyuhaData`)
  - `res://systems/` (`TimelineManager`, `PerspectiveManager`, `CombatSystem`, `AstraSystem`, `DialogueSystem`, `AudioDirector`)
  - `res://scenes/characters/` (`CharacterBody3D`, `Skeleton3D`, `AnimationTree`, `AnimationPlayer`)
  - `res://scenes/environments/` (3D arenas & palaces)
  - `res://scenes/ui/` (3D Character Selection, Astra Wheel, Sanskrit/Hindi Subtitles, Codex)

## Phase 5–6: Vertical Slice (First Playable)
1. **3D Character Selection Screen:** Select between **Arjuna**, **Karna**, **Bhishma**, **Duryodhana**, and **Draupadi** with 3D turntables, biographies, and Astra/Weapon loadouts.
2. **Shared Event Perspective Demo (`EVT_015` Dyuta Sabha):** Experience the same canonical event through Yudhishthira, Draupadi, Duryodhana, or Karna's eyes.
3. **Kurukshetra 3D Combat Slice (`EVT_022` Day 17 Arjuna vs Karna):** Full 3D chariot/archery combat (`CharacterBody3D`, `RayCast3D`, `Area3D`), Gandiva vs Vijaya, Astra invocation slow-motion, and Nagastra/Anjalika climax.

## Phase 7–10: Full 18-Parva Expansion
- Expand kingdoms (Hastinapura, Indraprastha, Panchala, Virata, Dwarka, Kurukshetra).
- Implement all 18 Kurukshetra days with Vyuha crowd/AI formations (`NavigationAgent3D`).
- Integrate full Hindi voice-over pipeline, classical Indian spatial audio, and Parvas 11–18 post-war/final journeys.
