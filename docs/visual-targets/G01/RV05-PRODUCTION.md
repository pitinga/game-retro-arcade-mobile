# RV05 — bounded animation and feedback

Baseline: [RV03](RV03/REVIEW.md) and [RV04](RV04/REVIEW.md) approved originals. Presentation-only; no new mechanics.

| Family | Contract |
|---|---|
| Flight | Existing approved frames; fixed pivot, thrust bounded; neutral on reduced motion |
| Rotor | Three approved frames, deterministic 12 Hz; fixed reduced frame |
| Wake | Three low-contrast foam marks per side, water-only placement |
| Shot | 0.10s muzzle feedback, existing projectile; reduced suppresses muzzle |
| Impact | Four original ordered frames, 0.30s |
| Bridge | 0.48s span-clipped burst, land unaffected |
| Refuel | HUD feedback preserved, restrained plane-side marks, no station damage |
| Death | 0.44s screen-anchored burst, clears stale effects |
| Checkpoint | 0.55s side brackets, no screen flash or camera shake |
| Reduced motion | Static single frame, 0.22s transient; no moving secondary effects |

## RV05 animation and effects candidate — 2026-12-09
RV04 owner-approved PR #27 merged at 5f66023191b09e462285762daf56b6507e387485 after final CI 48437151398 passed; central roadmap PR #30 integrated. RV05 feature feature/g01-rv05-animation-effects starts from main ef6df23a54b6b7a6a0b95559ff8cfaf2f6f3e461. Original four-frame burst atlas (144×36 native, transparent gutters); explicit bank/rotor frame helpers, bounded animated wake and muzzle feedback, differentiated impact/death/bridge effects, cyan checkpoint brackets and refuel markers. Bridge effects clipped to removed span only; existing RV03 sprites, RV04 scenery, model/geometry, shot/FUEL rules, scoring, controls, audio assets, HUD and other games unchanged. Queue cap 12, durations shot .10s/impact .30s/bridge .48s/death .44s/checkpoint .55s, reduced .22s fixed frame/no muzzle/wake/thrust/refuel motion, checkpoint/death clear stale effects; pause prevents advance, no screen flash/shake. Added M3 frame/alpha, timing, lifecycle, queue, reduced-motion tests; 48 actual ordered PNG fixtures planned at 360×640 and 1080×1920, including changed frames, expiry, bridge paired clipping and frozen reduced state. Deterministic fixtures not live-play or continuous video. Same-feature evidence writer; no review branch, public build upload or dependency changes. Consulted GodotPrompter 2d-essentials, animation-system and godot-testing, Awesome Gamedev create-game-assets, Awesome AI-Built Games live catalogue; official stable Godot 4.7.2 matches pin. No external art. New CI and screenshots not yet verified; no local Godot/device/independent review. Approved weight 67.5%; 77.5% only after RV05 owner approval/archive. Next validate exact-head runtime CI and ordered actual frames, correct defects, consolidate review; then owner gate and archive before integration. RV06-B remains separate.
