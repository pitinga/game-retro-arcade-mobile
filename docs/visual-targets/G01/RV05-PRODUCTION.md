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


[Consolidated visual acceptance gallery](../../screenshots/review/rv05/REVIEW.md).

## RV05 consolidated acceptance candidate — 2026-12-09
Runtime source ac7ef93f0c9752dbcb3918773cc37b88ffb73837 passed [M1–M6 and ARM64 CI](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48438599108) and [native visual CI](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48438571531). Evidence edc4c58c278184225a64251c558db21fd26c9210 changes only 48 PNGs and provenance/checksum manifests. CI validated all 48 native PNG signatures/dimensions and generated SHA-256 manifest; independently retrieved and recomputed SHA-256 for 12 representative PNGs covering every family, including two 3x frames, all matched. Remaining 36 hashes not independently recomputed in this checkpoint. Inspected all 24 ordered 1x states: distinct bank/rotor silhouettes, subtle wake/muzzle, burst progression and dissipation, refuel HUD/markers, death and checkpoint feedback. Bridge open versus early/late effects yielded zero outside-span tolerance differences at both densities (inside 601/548 pixels at 1x; 5397/5113 at 3x). Reduced early/late images have identical PNG blobs at both densities. M3 timing, cap and pause tests passed. [Native ordered gallery](docs/screenshots/review/rv05/REVIEW.md) ready for owner fidelity decision. These are deterministic injected presentation-event/model-state fixtures, not continuous recorded animation, actual route playthroughs, physical Android performance or accessibility certification. Effects stay intentionally small; shot/wake and late bursts are subtle at 1x. Evidence-only bot PR run 48438726153 ended action_required without jobs; exact reason not exposed; runtime CI passed. Documentation checkpoint triggers normal PR CI; verify exact head before merge. Approved weight remains 67.5%; 77.5% after owner approval and archival verification. PR #28 draft; no runtime change, extra branch, release, or independent review claim. Next obtain owner approval, archive exact originals and checksum manifest, retire capture writer, integrate after final CI, then RV06-B.


Owner approved 2026-12-09. [Canonical approved archive](RV05/README.md) and [gallery](RV05/REVIEW.md). Runtime CI passed; integration pending.
