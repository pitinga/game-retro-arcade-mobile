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
