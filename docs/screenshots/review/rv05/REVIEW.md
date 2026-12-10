# RV05 — owner visual acceptance gallery

**Status: implementation and runtime CI passed; owner fidelity approval pending.**

Actual Godot 4.7.2 Xvfb screenshots, not mockups. Frames are ordered by effect phase; they are not a recorded video or live-route playthrough. Each original 360×640 PNG has a corresponding 1080×1920 link. [Runtime source ac7ef93](https://github.com/pitinga/game-retro-arcade-mobile/commit/ac7ef93f0c9752dbcb3918773cc37b88ffb73837) · [Immutable evidence edc4c58](https://github.com/pitinga/game-retro-arcade-mobile/tree/edc4c58c278184225a64251c558db21fd26c9210/docs/screenshots/review/rv05) · [Provenance](README.md) · [SHA-256 manifest](SHA256SUMS).

| Validation | Result |
|---|---|
| M1–M6 / ARM64 | [Passed](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48438599108) |
| Native fixtures | [48/48](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48438571531) |
| Integrity | 48 PNG dimensions and manifest generated in CI; 12 representative read-back SHA-256 checks passed |
| Bridge effects | Zero differences outside span tolerance at both densities, early and late |
| Reduced motion | Identical early/late PNG blobs at both densities |
| Timing, pause and 12-event cap | M3 passed |
| Owner approval | Pending |

## Banking

| bank-left | bank-right |
| --- | --- |
| ![bank-left](bank-left-1x.png) | ![bank-right](bank-right-1x.png) |
| [1080×1920](bank-left-3x.png) | [1080×1920](bank-right-3x.png) |

## Rotor phases

| rotor-0 | rotor-1 | rotor-2 |
| --- | --- | --- |
| ![rotor-0](rotor-0-1x.png) | ![rotor-1](rotor-1-1x.png) | ![rotor-2](rotor-2-1x.png) |
| [1080×1920](rotor-0-3x.png) | [1080×1920](rotor-1-3x.png) | [1080×1920](rotor-2-3x.png) |

## Wake

| wake-0 | wake-1 |
| --- | --- |
| ![wake-0](wake-0-1x.png) | ![wake-1](wake-1-1x.png) |
| [1080×1920](wake-0-3x.png) | [1080×1920](wake-1-3x.png) |

## Shot / expiry

| shot-early | shot-expired |
| --- | --- |
| ![shot-early](shot-early-1x.png) | ![shot-expired](shot-expired-1x.png) |
| [1080×1920](shot-early-3x.png) | [1080×1920](shot-expired-3x.png) |

## Impact: ordered burst frames

| impact-0 | impact-1 | impact-2 | impact-3 |
| --- | --- | --- | --- |
| ![impact-0](impact-0-1x.png) | ![impact-1](impact-1-1x.png) | ![impact-2](impact-2-1x.png) | ![impact-3](impact-3-1x.png) |
| [1080×1920](impact-0-3x.png) | [1080×1920](impact-1-3x.png) | [1080×1920](impact-2-3x.png) | [1080×1920](impact-3-3x.png) |

## Bridge: open / early / late effect

| bridge-open | bridge-early | bridge-late |
| --- | --- | --- |
| ![bridge-open](bridge-open-1x.png) | ![bridge-early](bridge-early-1x.png) | ![bridge-late](bridge-late-1x.png) |
| [1080×1920](bridge-open-3x.png) | [1080×1920](bridge-early-3x.png) | [1080×1920](bridge-late-3x.png) |

## Refuel

| fuel-start | fuel-active |
| --- | --- |
| ![fuel-start](fuel-start-1x.png) | ![fuel-active](fuel-active-1x.png) |
| [1080×1920](fuel-start-3x.png) | [1080×1920](fuel-active-3x.png) |

## Death

| death-early | death-late |
| --- | --- |
| ![death-early](death-early-1x.png) | ![death-late](death-late-1x.png) |
| [1080×1920](death-early-3x.png) | [1080×1920](death-late-3x.png) |

## Checkpoint

| checkpoint-early | checkpoint-late |
| --- | --- |
| ![checkpoint-early](checkpoint-early-1x.png) | ![checkpoint-late](checkpoint-late-1x.png) |
| [1080×1920](checkpoint-early-3x.png) | [1080×1920](checkpoint-late-3x.png) |

## Reduced motion

| reduced-early | reduced-late |
| --- | --- |
| ![reduced-early](reduced-early-1x.png) | ![reduced-late](reduced-late-1x.png) |
| [1080×1920](reduced-early-3x.png) | [1080×1920](reduced-late-3x.png) |

## Review scope

Inspect the bounded visual feedback, preserving approved sprite pivots, terrain, HUD and collision readability. Effects use the existing gameplay event contract. The shot, wake and late burst are intentionally restrained. The fuel fixture injects feedback at a fixed fuel value, not a complete real refueling run; death and checkpoint fixtures likewise inject events. Static ordered frames and regression tests do not certify continuous movement, physical-device accessibility, frame rate, legal clearance or publication. After explicit approval, archive exact originals under docs/visual-targets/G01/RV05, verify read-back, retire the capture writer and integrate after exact-head CI.
