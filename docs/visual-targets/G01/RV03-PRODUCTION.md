# RV03 — River Raid production families

Baseline: owner-approved [RV02 archive](RV02/README.md); keep the R1 art direction, 360×640 logical canvas, nearest filter, original source, unchanged model/collision. Family status is not acceptance until CI, actual native inspection and source/provenance checks.

| Family | Current frame contract | Next production work | Status |
|---|---|---|---|
| Aircraft | plane/plane_left/plane_right 16×16 source units, 32×32 displayed, pivot 8,8 | Bank silhouettes, preserve neutral; immunity, thrust and death feedback coordination with RV05 | Bank candidate CI passed; native review pending |
| Boat | 11×18 source units, center pivot, model-derived display extent | Distinct hull/deck/cabin, wake/impact contract | Candidate; CI passed, native visual review pending |
| Helicopter | three 16×10 source frames, fixed center | Cohesive body, cockpit, tail and rotor silhouette | Candidate; CI passed, native visual review pending |
| Jet | two 18×10 source frames, fixed center | Directional propulsion and coherent metal material | Candidate; CI passed, native visual review pending |
| FUEL | 18×38 source units, exactly 36×76 interaction footprint | Legibility, station material, refill feedback only, indestructible | Pending |
| Bridge | geometry-derived road, supports and over-water span | Original modular deck/material and intact/destroyed pair | Pending |

For each family: native dimensions, alpha and gutters, stable logical pivot/extent, visual state distinction, no hitbox growth; source Git blob and provenance; actual screenshots/contact sheet; M1–M6 and Android ARM64 CI. For bridge, exact unchanged land pixels outside span. No new mechanics or release. Preserve original SVG atlas layout unless a tested migration is justified. No placeholder asset marked final.

## RV03 aircraft and enemy production candidate — 2026-12-09
RV02 owner acceptance merged to main at [7f866d6](https://github.com/pitinga/game-retro-arcade-mobile/commit/7f866d6e2aedb3cb822bf1e479deccfd6b044df3) via PR #25; exact archive commit 9797a31 passed [CI 48405778608](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48405778608). Central roadmap PR #28 merged at bd0171f; RV03 PR #26 now targets main. First bank candidate cf05737 passed [CI 48406182317](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48406182317), including M1–M6 and ARM64 QA identity. New candidate refines original silver boat hull/deck/cabin, three stable helicopter body/rotor frames, and mirrored jet directions with metal panels, cockpit and warm propulsion detail. Retains original atlas dimensions, cell bounds, model-derived footprints and all runtime logic. Adds M3 center/gutter, rotor-distinction and jet-direction checks. Adds dedicated branch-only native Godot evidence workflow and deterministic presentation fixtures for neutral/left/right/reduced aircraft, boat, three rotor phases and both jet directions at 1x and 3x (20 expected PNGs). Evidence-only branch review/g01-rv03, no APK upload, dependency or publication change; no force push. New tests and renders not yet run; no local Godot, native image inspection or standalone raster scanner in this cycle. RV03 remains in progress: review exact-head CI and actual screenshots, then FUEL/bridge families and final visual QA; motion effects remain RV05. No gameplay, collision, water, shell or other games changed. GodotPrompter 2d-essentials, Awesome Gamedev create-game-assets, Awesome AI-Built Games live README (catalogue only, not played) consulted; no third-party assets. Weighted approval stays 32.5%. Naming cleanup separate; physical Android/legal/final independent reviews remain pending.


Candidate evidence: [20 native captures](../../../screenshots/review/rv03/README.md) on this same feature; source 3421cc2 and successful capture run 48427438939. No separate review branch required; acceptance is pending.
