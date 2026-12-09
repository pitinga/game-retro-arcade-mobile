# RV03 — owner visual acceptance gallery

**Status: implementation and runtime CI passed; owner visual acceptance pending.**

These are actual Godot 4.7.2 Xvfb captures, not concept art or physical Android tests. The approved RV02 art direction and gameplay contracts remain binding. All screenshots below are original 360×640 PNGs; select the 1080×1920 link for the corresponding native 3x capture. Evidence source [8432e58](https://github.com/pitinga/game-retro-arcade-mobile/commit/8432e587f5ffa3ece1b1609b9fba2fac5dfe3a71), immutable evidence [c7d4d92](https://github.com/pitinga/game-retro-arcade-mobile/tree/c7d4d92397da89666eddcc1beef633db10c5ec4e/docs/screenshots/review/rv03/), [provenance](README.md), [SHA-256 manifest](SHA256SUMS).

| Validation | Result |
|---|---|
| Runtime M1–M6 / ARM64 | [Passed](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48430389075) |
| Native visual fixtures | [28/28 passed](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48430381461) |
| Bridge paired comparison | Zero differences outside span tolerance, at 1x and 3x |
| Evidence integrity | 20 unchanged prior verified blobs; 8 new PNGs independently verified against SHA-256 and native dimensions |
| Owner fidelity decision | Pending |

## Aircraft — neutral, left, right

| plane-neutral | plane-left | plane-right |
| --- | --- | --- |
| ![plane-neutral](plane-neutral-1x.png) | ![plane-left](plane-left-1x.png) | ![plane-right](plane-right-1x.png) |
| [1080×1920](plane-neutral-3x.png) | [1080×1920](plane-left-3x.png) | [1080×1920](plane-right-3x.png) |

## Aircraft — reduced motion and boat

| plane-reduced | boat |
| --- | --- |
| ![plane-reduced](plane-reduced-1x.png) | ![boat](boat-1x.png) |
| [1080×1920](plane-reduced-3x.png) | [1080×1920](boat-3x.png) |

## Helicopter rotor phases

| heli0 | heli1 | heli2 |
| --- | --- | --- |
| ![heli0](heli0-1x.png) | ![heli1](heli1-1x.png) | ![heli2](heli2-1x.png) |
| [1080×1920](heli0-3x.png) | [1080×1920](heli1-3x.png) | [1080×1920](heli2-3x.png) |

## Jet directions

| jet-left | jet-right |
| --- | --- |
| ![jet-left](jet-left-1x.png) | ![jet-right](jet-right-1x.png) |
| [1080×1920](jet-left-3x.png) | [1080×1920](jet-right-3x.png) |

## FUEL approach / refill

| fuel-approach | fuel-refill |
| --- | --- |
| ![fuel-approach](fuel-approach-1x.png) | ![fuel-refill](fuel-refill-1x.png) |
| [1080×1920](fuel-approach-3x.png) | [1080×1920](fuel-refill-3x.png) |

## Bridge intact / opened

| bridge-intact | bridge-open |
| --- | --- |
| ![bridge-intact](bridge-intact-1x.png) | ![bridge-open](bridge-open-1x.png) |
| [1080×1920](bridge-intact-3x.png) | [1080×1920](bridge-open-3x.png) |

## Review scope

- Confirm visual fidelity of aircraft, boat, helicopter, jet, FUEL and bridge families; no new art-direction proposal.
- FUEL remains indestructible, with exact interaction footprint and refill state. Bridge land roads and supports are unchanged after destruction; the water span alone disappears.
- FX timing, scenery, HUD/menu and physical-device validation remain later gates. The fixture screenshots do not prove live-route playability or final legal clearance.
- After explicit owner approval, archive exact approved originals and provenance under `docs/visual-targets/G01/RV03/`, verify committed hashes, update acceptance ledger and merge PR #26 after CI.
