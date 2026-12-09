# Asset provenance
| Path | Origin | Rights | Date |
|---|---|---|---|
| icon.svg | Original geometric SVG authored for this project during M1; no reference image | project-authored; no third-party assets incorporated; owner to confirm final clearance | 2026-11-24 |
Icon git blob SHA: fb07ab9bcaf5ab9a513f1c4a278f8c61fddf2078.

No third-party game art, music, ROM or screenshot. Godot default font provided with engine; include engine third-party notices before distribution. Icon is prototype, not final commercial branding.

## G01 Premium Remaster — 2026-12-07

| Asset | Original source / tool | Scope and dimensions | Rights / review |
|---|---|---|---|
| river-shooter/atlas.svg | ChatGPT-assisted original low-resolution SVG geometry, authored for pitinga | 128×96; three aircraft frames, boat, three rotor frames, two jet orientations, 18×38 FUEL, tree/rock/grass, three blast frames, shot/thrust; transparent cell margins, nearest filtering | Project MIT; no external pixels, historical sprites or third-party logos; formal similarity/owner review pending |
| river-shooter/water.svg | ChatGPT-assisted original geometric SVG tile | 64×64, opaque, muted horizontal reflections, repeated in world coordinates | Project MIT; no external source |
| ../games/river-shooter/presentation.gd | ChatGPT-assisted original GDScript PCM synthesis | 16 kHz signed mono; shot, impact, bridge, death, fuel, low, engine loop, ambient loop, checkpoint; no recordings | Project MIT; listening and loudness review pending |
| ../games/river-shooter/premium_render.gd | ChatGPT-assisted original Godot renderer | Geometry-driven modular land/shore/road, HUD digits, clipping and animations | Project MIT; screenshot review pending |

Author attribution: pitinga project, ChatGPT-assisted source. No third-party content imported. Modifications are tracked by Git; immutable Git blob hashes for these source assets are recorded below after tree creation. Frame rectangles and center pivots are declared in premium_render.gd; FUEL sprite at 2× matches the collision rectangle; enemy draw bounds derive from the model. The player has decorative wings outside the collision circle. Automated technical checks must pass; legal/commercial clearance and visual similarity review remain separate from technical acceptance.

Git blob SHA (immutable source content):
- `assets/river-shooter/atlas.svg`: `44b9b16af683bc1f25e70732da6fbd872cc8f6ca`
- `assets/river-shooter/water.svg`: `69182c4aecb6d7bd2fa08027d18d9538e5a1eaa4`
- `games/river-shooter/premium_render.gd`: `3da66e537625fda8347af2b2ff1880aabb692cc7`
- `games/river-shooter/presentation.gd`: `2bfe27fca6f1a22214725dfecf1e518dd568870a`

## R5 card — 2026-12-07
`river-shooter/card.svg` (160×80): original geometric river scene and exact R4 aircraft geometry reused from the project atlas; ChatGPT-assisted, project MIT, no external assets; nearest filtering. Decorative catalog illustration, not a runtime screenshot. Owner similarity/visual review pending.

Git blob SHA: `61c1a93981987d9cd0fac15896c17de12f0be74b`.

## R6 polish revision — 2026-12-07
Original atlas source increased to 256×192 (128×96 logical coordinate system; source rectangles scaled 2×), refined original fine material details, 64×64 non-uniform water tile and 320×160 card. Logical silhouette and FUEL collision footprint unchanged. Project-authored ChatGPT-assisted geometry; no external pixels. Visual and legal acceptance pending.

R6 immutable source blob SHA:
- `assets/river-shooter/atlas.svg`: `92960c2ae76aa04942aa49aaedb1f61ad2108413`
- `assets/river-shooter/card.svg`: `5aa1a44beb9e4ec8ad59fe3ae94b817db9a075c6`
- `assets/river-shooter/water.svg`: `baa4305902593be68f75c0eb2b00288825676909`
- `games/river-shooter/premium_render.gd`: `11b2369407d6b9df276c876da21085ef2b47b88c`

## Planned Premium Remaster 2.0 production
[Deep visual reformulation](../docs/RIVER-RAID-VISUAL-REFORMULATION.md) defines new hero-first modular asset families, normalized frame/pivot/alpha and tile QA, original master/runtime sources and provenance records. The R6 existing assets are a rejected visual baseline, not approved production artwork. No new asset was produced at this planning checkpoint; preserve prior hashes and append new immutable records only after real creation.


## Current binding owner decision — 2026-12-08

The owner approved **R1-Proposta-Visual-Unica-Corrigida.png**, the single consolidated 14-panel 03 Premium Remaster concept, as the artistic quality target. This supersedes exploratory A–D / 2.5D proposals and inconsistent earlier concept details; historical approved originals remain intact. Approval is of the art target, not current runtime or release. Intended archive: `docs/visual-targets/G01/R1/R1-Proposta-Visual-Unica-Corrigida.png`; 1448×1086 PNG, 2,243,185 bytes, SHA-256 `9aa26798f31d0b6660aeed92d8b215d9611cdab618ecd753af62d4b7c0077467`, expected Git blob `d4cf269d2ddab10510820a52475efe9ee9e00431`. Archive status PR_OPEN_VERIFIED (P0 transfer resolved in PR #23; main merge/read-back pending): exact PNG committed at e773cbedfc8fb9c938677a10cbf40fc2070030b5 and independently retrieved from GitHub, decoded size 2,243,185 bytes and SHA-256 match the original. Six private temporary Library chunks (500,000 Base64 characters maximum, four read windows of at most 500 lines per chunk) were reconstructed with per-chunk and full SHA-256 verification; all six temporary entries moved to trash. Initial smaller-window read exceeded call budget; no image regeneration, compression or runtime change. Preserve prior originals. Follow [the binding decision record](../docs/visual-targets/G01/ART-TARGET-DECISION.md) and resume ledger. Transfer verified in PR #23; close the main archive gate only after integration and exact-byte read-back. Independent FUEL correction and shell engineering can proceed.

- Preserve clean top-down portrait gameplay, wide blue river, thin green banks, compact yellow aircraft, small original enemies, compact consistent score/lives/FUEL/pause HUD. No artificial white dashed line on the river, visual clutter, new mechanics, perspective shift, new title or 2.5D migration. V07/V08 are the only authoritative bridge visual pair in the new board: same geometry, symmetrical narrowing, identical land roads and supports; only the over-water span destroyed, clear passage afterward. Do not add a redundant bridge concept panel. FUEL is **indestructible** per owner playtest; continuous refill even while firing, no damage/consumption/score from shots. Preserve the remaining physics, inputs, difficulty, saves and entitlement. The shared catalogue and next G01 presentation/details screen are P0; prioritize their approved menu direction (not a generic list), native layouts and real captures, before completing the other G01 art. The board is concept only, not a texture or runtime screenshot.

## RV06-A shell-only original illustrations
New `assets/shell/header.svg` (320×80) and `assets/shell/G01.svg`–`G10.svg` (320×144) are original project-authored vector illustrations generated as native code assets for the shell, not copied from approved mockup or third-party sources, not runtime gameplay sprites, and not final art for other nine titles. Keep original approved catalog PNG only under docs/visual-targets/shell/RV06-A. Actual rendered appearance and owner approval pending. No licensed external fonts or new dependencies.

## Compact illustrated catalog — 2026-12-08

`assets/shell/catalog-art.webp` is an original AI-generated sheet of ten project-specific illustrations, cropped and packed into 400×160 tiles for this catalog. The source prompt described independent landscapes and subjects. The approved UI concept supplied layout guidance only. `card-icons.svg` contains ten original vector pictograms; `header.svg` is the revised 360×52 sunset/joystick banner. All three assets are shell-only. The older individual previews above document the prior candidate.


## RV02 first implementation candidate — 2026-12-08
Branch `feat/g01-rv02-hero-slice`, stacked on approved RV06-A PR #24. Initial original editable SVG aircraft and FUEL modules retain existing atlas frame positions, 256x192 source and logical footprints. Water tile remains 64x64, with deterministic low-contrast currents. Renderer adds land-only material clusters, span-only steel detailing and HUD trim; model, controls, scores, collision, other games and shell unchanged. This is a preliminary candidate, not accepted visual fidelity. The exact approved target is archived; direct pixel inspection of target and actual native-size renders has not occurred in this cycle. Existing M1–M6 and paired bridge capture gates must run; no local Godot execution or physical QA. Next inspect actual V04/V06/V07/V08 renders against target, compare 2x/3x density and refine art before owner gate. Consulted GodotPrompter 2d-essentials/godot-testing, Awesome Gamedev create-game-assets, Awesome AI-Built Games current catalogue (ClaudeSpace, Quasar Saz, Pong Arcade descriptions only), governance docs-sync-audit/update-implementation-plan at pinned revision 8d5f0a6. No third-party assets or dependencies. RV06-A approved; progress remains 17.5%; RV02 in progress. No publication.


## RV02 target-driven refinement — 2026-12-08
Directly inspected the archived original 14-panel PNG at blob d4cf269d2ddab10510820a52475efe9ee9e00431. V04/V06/V07/V08 reference has deep blue textured water, vivid yellow/gold aircraft with red wing accents, red longitudinal FUEL with white lettering, sunlit green banks and bright steel bridge deck. Refined original editable source atlas accordingly (FUEL lettering is vector paths rotated inside its fixed frame, not a font or copied reference pixels). Fixed screen-grid material jitter by anchoring terrain accents to world coordinates; increased bridge-pair regression coverage from three sampled pixels to the interior horizontal bridge band outside the span, with two-pixel raster tolerance. Added atlas gutter and red FUEL palette checks. First candidate run 48177772639 observed M1–M6 and captures successful before APK export completion; do not equate that with new HEAD validation. No local Godot or network clone in sandbox; actual revised render comparison, 2x/3x evaluation, exact new CI, physical QA and owner fidelity acceptance remain pending. Weighted approval 17.5%. No model, shell, collision, controls, monetization or release change. PR #25 remains draft stacked on #24.


## RV02 visual comparison and refinement — 2026-12-09
Directly reviewed approved concept blob d4cf269d2ddab10510820a52475efe9ee9e00431 and before evidence commit bf0e4960c0c2dda74736989c54b6ab1ccee03e3b (V04/V06/V07/V08 1x and V04/V07 3x). Both CI runs 48230302781 and 48230309049 succeeded on e59e431; 12/12 density renders, bridge outside=0 at all densities (inside=2919/11439/25559). Observed flat sparse banks, repetitive water, tiny aircraft and orange block thrust, flat bridge lacking support, FUEL missing ripples, small pause mark. Implemented bounded 32x32 decorative aircraft, brighter gold/red palette, twin blue thrust, 128x128 original deterministic wraparound water tile, denser strictly land-side vegetation/stone clusters, terrestrial bridge abutments independent of destroyed state, FUEL ripples rendered below terrain/roads, finer fuel gauge segmentation and scaled pause text. No physics, collision, model, score, input, monetization, shell or dependency changes; no concept pixels copied. Updated M3 tile/extent assertions and broadened density bridge comparison band to include supports. Existing CI/workflows unchanged; candidate requires exact-head CI and fresh rendered image inspection, not claimed approved. Preserve compact scale rather than matching exaggerated concept aircraft size or injecting enemies into live routes. Compare new evidence to bf0e496, iterate before owner fidelity gate. RV01/RV06-A accepted 17.5%; RV02 in progress; no merge or publication. Consulted GodotPrompter 2d-essentials/assets-pipeline/godot-testing; Awesome Gamedev create-game-assets; Awesome AI-Built Games live catalogue ClaudeSpace/Quasar Saz/Oyster Arcade descriptions only; Make a Game plan-check reference (existing Godot project, no browser-game build); Superpowers executing-plans/verification-before-completion; Trail of Bits differential-review adapter (no independent scanner); GitHub git-commit, governance docs-sync-audit/update-implementation-plan, security test-gap-audit pinned 8d5f0a6 sources verified. No local Godot, no red-green local run; CI remains necessary. Physical Android pending.
