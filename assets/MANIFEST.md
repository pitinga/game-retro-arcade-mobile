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
