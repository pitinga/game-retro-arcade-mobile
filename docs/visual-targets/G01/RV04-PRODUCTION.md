# RV04 — modular environment production

Baseline: [owner-approved RV03 gallery](RV03/REVIEW.md). Environment-only, no new art direction or gameplay.

| Family | Candidate contract | Gate |
|---|---|---|
| Water | 512u base + 768u secondary reflections, explicit wrap, distance anchored | Wrap/frozen frame and route samples |
| Shore | Inward-only variable material bands | Clear physical corridor |
| Terrain | Sparse world-anchored patches | Padded placement, road exclusion |
| Island | Consistent shore/grass material and core foliage | Generated sector-three fork |
| Scenery | Six original transparent modules | Alpha/gutters and footprint |
| Bridge | RV03 deck, roads and supports unchanged | Paired pixel comparison |

## RV04 environment candidate — 2026-12-09
RV03 accepted PR #26 merged at 919b3a4 after exact archive-head CI 48433153362 passed; main CI 48434132918, screenshots 48434132774 and cleanup 48434133320 passed. Branch feature/g01-rv04-environment starts from current main 87f89910fee39b15574bc9603fdfe2f2ac45a742 (only refreshed screenshots beyond merge). Implemented original 768px transparent reflection layer over approved 512px water, explicit source wrapping, world-distance anchoring (combined 1536u period); independent six-cell 192×80 scenery atlas (oak/pine/stone/grass/shrub/patch); inward-only shore ramps and consistent fork-island material, padded deterministic land-only decoration and road exclusion. RV03 aircraft/enemy/FUEL/bridge art, model, geometry, game RNG, roads/supports, HUD and rules unchanged. Added M3 alpha/gutter, reflection and footprint tests, 20 native 1x/3x fixtures with safe-lane blue samples, frozen-frame equality and paired bridge regression. Same-feature capture workflow only, no public build upload. GodotPrompter 2d-essentials, Awesome Gamedev create-game-assets, Awesome AI-Built Games live catalogue consulted; official stable Godot 4.7.2 matches pin. New candidate CI, native screenshot review and independent raster/device checks not yet performed. No external art or dependencies. Approved weight 52.5%; 67.5% only after RV04 approval/archive. Next check exact-head CI, inspect rendered gallery and fix issues before owner acceptance; RV05 effects separate. No publication or naming cleanup.


[Consolidated visual acceptance gallery](../../screenshots/review/rv04/REVIEW.md).

## RV04 consolidated acceptance candidate — 2026-12-09
Runtime source 9040dae58ed8218141dca364bb35bb93ace56368 passed [M1–M6 and ARM64 CI](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48434885630) and [native visual CI](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48434876641). Evidence commit fa5d64ef9365c6a6d3698e5f193373e051b538e7 contains only 20 PNGs and provenance/hash manifests. Independently retrieved all 20 PNGs, verified SHA-256, PNG signatures and exact 360×640/1080×1920 dimensions against the committed manifest. Inspected nine distinct 1x scenes; frozen-repeat PNGs identical to open at both densities. Water before/after the 512u wrap shows no obvious seam in inspected frames; this is not continuous motion or performance certification. Both island routes remain visually clear; vegetation is sparse and inside terrestrial shapes; island tips follow the model. Bridge pair outside-span tolerance differences 0 at 1x/3x, inside 3336/30168 pixels. Across eight route fixtures at each density, 26,970 sampled safe-lane pixels, zero failures (not exhaustive live-route proof). [Consolidated native gallery](docs/screenshots/review/rv04/REVIEW.md) ready for owner fidelity decision. Evidence-only bot PR run 48435052649 concluded action_required with no jobs; exact reason not exposed, runtime CI passed. This documentation checkpoint triggers ordinary PR CI; verify exact head before merge. RV04 implementation and technical evidence passed; owner approval pending, 52.5% approved, 67.5% upon owner approval and exact archive. PR #27 remains draft; no new branches, runtime changes, publication or physical Android/independent review claims. Next: owner approval, archive originals without duplication, retire RV04 capture writer, merge after CI, then RV05.


Owner accepted 2026-12-09. [Canonical approved archive](RV04/README.md) and [gallery](RV04/REVIEW.md). Runtime CI passed; integration pending.
