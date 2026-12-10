# RV04 — owner visual acceptance gallery

**Status: implementation and runtime CI passed; owner fidelity approval pending.**

Actual Godot 4.7.2 Xvfb captures, not mockups. Each image is an original native 360×640 screenshot with a 1080×1920 counterpart linked below. Generated sector geometry; enemies cleared for water-lane sampling. No new gameplay or art direction. Source [9040dae](https://github.com/pitinga/game-retro-arcade-mobile/commit/9040dae58ed8218141dca364bb35bb93ace56368), immutable [evidence fa5d64e](https://github.com/pitinga/game-retro-arcade-mobile/tree/fa5d64ef9365c6a6d3698e5f193373e051b538e7/docs/screenshots/review/rv04), [provenance](README.md), [SHA-256 manifest](SHA256SUMS).

| Validation | Result |
|---|---|
| M1–M6 / ARM64 | [Passed](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48434885630) |
| Native fixtures | [20/20](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48434876641) |
| PNG read-back | 20/20 SHA-256 and dimensions matched |
| Safe-lane samples | 26,970; zero failures |
| Bridge pair | 0 differences outside span tolerance at both densities |
| Frozen-frame repeat | Identical PNG blobs at both densities |
| Owner approval | Pending |

## Open river / frozen repeat

| open | static-repeat |
| --- | --- |
| ![open](open-1x.png) | ![static-repeat](static-repeat-1x.png) |
| [1080×1920](open-3x.png) | [1080×1920](static-repeat-3x.png) |

## Water tile wrap: before / after

| scroll-before-wrap | scroll-after-wrap |
| --- | --- |
| ![scroll-before-wrap](scroll-before-wrap-1x.png) | ![scroll-after-wrap](scroll-after-wrap-1x.png) |
| [1080×1920](scroll-before-wrap-3x.png) | [1080×1920](scroll-after-wrap-3x.png) |

## Bridge approach / intact / destroyed

| approach | bridge-intact | bridge-open |
| --- | --- | --- |
| ![approach](approach-1x.png) | ![bridge-intact](bridge-intact-1x.png) | ![bridge-open](bridge-open-1x.png) |
| [1080×1920](approach-3x.png) | [1080×1920](bridge-intact-3x.png) | [1080×1920](bridge-open-3x.png) |

## Fork approach / interior / exit

| fork-approach | fork-interior | fork-exit |
| --- | --- | --- |
| ![fork-approach](fork-approach-1x.png) | ![fork-interior](fork-interior-1x.png) | ![fork-exit](fork-exit-1x.png) |
| [1080×1920](fork-approach-3x.png) | [1080×1920](fork-interior-3x.png) | [1080×1920](fork-exit-3x.png) |

## Review scope

Inspect water reflections, shoreline/terrain, island transitions, vegetation variety and readability of navigation lanes. The intact/destroyed bridge pair preserves terrestrial material. Static screenshots and sampled pixels do not certify continuous motion, every live route, phone performance, legal clearance or publication. Remaining animation/FX belongs to RV05. After explicit approval, archive the exact PNGs under docs/visual-targets/G01/RV04, verify read-back, retire capture writer and merge after exact-head CI.
