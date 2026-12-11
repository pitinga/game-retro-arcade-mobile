# RV08 — Gameplay continuity, pacing and visual finish

Status: OPEN / owner playtest correction, 2026-12-10. G01 only. Base d22a2d4efb93f2d0ec3ad8d8f814609c3021b492. Preserve historical references, supersede conflicting scale/density assumptions by the latest owner direction. Do not change other games or commercial behavior.

## 1. Continuous flight (P0)

Observed source: model.gd:417–428 calls generate_sector after advancing beyond length. generate_sector (56–86) replaces geometry and clears object/ledger arrays; _reset_attempt (88–101) resets distance, elapsed, fuel, player center, immunity, fire cooldown, bridge state, shots and controls. Sector progression restores x, energy and touch rebase, but visible geometry, objects, water/terrain phase and motion need continuity. Inspect renderer/presentation checkpoint behavior before editing; root code path is confirmed, precise visible effect is owner-reported, not reproduced here.

- Use continuous world coordinates or proven equivalent with overlapping buffered sections generated before becoming visible, stable entity identities and deterministic seams.
- Successful bridge passage must preserve scroll, position, velocity, touch ownership/gesture, fuel, shots, animation phase, elapsed time, score and lives; normal progressive difficulty may change smoothly without a visible jump.
- Bridge and land roads leave the viewport naturally, next terrain already exists ahead. Retire entities only after they are out of the relevant simulation/render region. Bound memory and object count over long runs; distinguish loss/checkpoint recovery from successful traversal.
- Test actual non-injected bridge destruction and traversal across multiple sector seams, all difficulty levels and both fork sides when applicable; verify frame-to-frame displacement bounds, stable objects/road/water phase, score/fuel continuity and no extra immunity or touch reset. Record ordered frames and continuous gameplay video, not just two static endpoints. Compare state signatures under 30/60/120 FPS outer updates. Include long-run bounded memory and retry semantics tests.

## 2. Scale and encounter pacing (P0)

Measured source baseline: logical field 360×576; river geometry OPEN_MIN/MAX 306/328 (85–91% width), bridge span 144; player renderer AIRCRAFT_EXTENT 32×32 (actual opaque extent may differ), collision radius 9; enemy half extents boat 11×18, helicopter 16×10, jet 17×10. Enemy spawn z interval 320, with exclusions within 220 of bridge and 330 of fork. At normal initial speed 139.2 units/s, nominal interval ~2.3 s before exclusions. This is a source calculation, not measured encounter rate.

- Increase readable player/enemy scale, match collision geometry fairly and retain recognizable original silhouettes. Adjust river width and curves to generate meaningful navigation, varying wider rest sections and narrower combat passages.
- Increase meaningful encounter density, mixed enemy patterns and movement, safe fuel approach and risk/reward; test pacing instead of uniformly crowding the screen.
- Prototype several measurable configurations (e.g. 1.25–1.5× sprite scale, tighter variable river and shorter enemy interval) as hypotheses, not accepted thresholds. Measure actual opaque footprint, simultaneous visible enemies, time between meaningful threats, navigable width, shot/avoidance opportunities, fuel access and route solvability on all difficulties; compare with baseline at native mobile size. Confirm no unfair spawn or unavoidable damage. Playtest before locking numbers.
- Original River Raid is a gameplay benchmark for continuous scrolling and encounter rhythm, not authorization to reproduce protected graphics or copy level data.

## 3. Visual production pass (P1, after geometry/pacing)

Improve original water, terrain, sprites, bridge materials, HUD and modal/result art against R1 premium material quality at the newly accepted gameplay proportions. Preserve visual-only tutorial, HUD/audio-only low-fuel and indestructible fuel. No unnecessary text or clutter. Separate shared-shell issues from this G01 pilot. Do not revert approved UI choices solely because a reviewer requested it.

## 4. Acceptance

Continuous live-play evidence across bridges plus owner playtest of installable private APK; automated deterministic full-world replay at 30/60/120 FPS, existing regression/safety gates, native screenshots, performance/memory/audio/accessibility checks, independent code + visual reviews on the actual new runtime, 5/5 applicable art criteria with authorized deviations and final owner approval. No release or monetization without explicit authorization. Prior integrated progress is not a measure of these new gates.

## Planning references actually consulted

GodotPrompter 2d-essentials and godot-testing; Awesome Gamedev Agent Skills level-design (measure, test traversal, pace, dress last); Awesome AI-Built Games game-discovery and current upstream README (ClaudeSpace and Oyster Arcade catalog descriptions only, not played or reused). Existing Godot 4.7.2 pin unchanged, no dependencies added. No runtime implementation, engine tests or APK build in this checkpoint.

## Original gameplay benchmark

See [Atari 2600 benchmark](RV08-ATARI-BENCHMARK.md): source-derived normalized speed, geometry, proportions and encounter density. Use as a measurable reference, not an exact clone or a substitute for owner playtest. No implementation values approved yet.

## Orientation and faithful gameplay feasibility — open decision

Owner raised landscape as a possible collection-wide standard, not approval. Compare controlled G01 4:3 classic landscape, adapted 16:9 landscape, and corrected 9:16 portrait at the same simulation state; keep other titles unchanged until pilot acceptance. [Historical references and experiment plan](RV08-ATARI-REFERENCES.md). Preserve original art/brand and current owner gameplay exceptions; no literal source translation, no copied manual/ROM/code, no distribution permission inferred.
