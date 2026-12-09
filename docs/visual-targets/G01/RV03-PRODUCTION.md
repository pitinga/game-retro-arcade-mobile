# RV03 — River Raid production families

Baseline: owner-approved [RV02 archive](RV02/README.md); keep the R1 art direction, 360×640 logical canvas, nearest filter, original source, unchanged model/collision. Family status is not acceptance until CI, actual native inspection and source/provenance checks.

| Family | Current frame contract | Next production work | Status |
|---|---|---|---|
| Aircraft | plane/plane_left/plane_right 16×16 source units, 32×32 displayed, pivot 8,8 | Bank silhouettes, preserve neutral; immunity, thrust and death feedback coordination with RV05 | First bank candidate |
| Boat | 11×18 source units, center pivot, model-derived display extent | Distinct hull/deck/cabin, wake/impact contract | Pending |
| Helicopter | three 16×10 source frames, fixed center | Cohesive body, cockpit, tail and rotor silhouette | Pending |
| Jet | two 18×10 source frames, fixed center | Directional propulsion and coherent metal material | Pending |
| FUEL | 18×38 source units, exactly 36×76 interaction footprint | Legibility, station material, refill feedback only, indestructible | Pending |
| Bridge | geometry-derived road, supports and over-water span | Original modular deck/material and intact/destroyed pair | Pending |

For each family: native dimensions, alpha and gutters, stable logical pivot/extent, visual state distinction, no hitbox growth; source Git blob and provenance; actual screenshots/contact sheet; M1–M6 and Android ARM64 CI. For bridge, exact unchanged land pixels outside span. No new mechanics or release. Preserve original SVG atlas layout unless a tested migration is justified. No placeholder asset marked final.