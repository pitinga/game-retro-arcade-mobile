# Project context — game-retro-arcade-mobile

Godot 4.7.2 mobile collection of ten original arcades; shared shell and gameplay model, GDD documents and M1–M6 tests in source.

Read README, project.godot, existing tests and workflows before changes. Canonical [individual roadmap](https://github.com/pitinga/pitinga-development/blob/main/docs/MOBILE-GAMES-ROADMAP.md); follow the corresponding MGS task, preserve private planning and verify actual HEAD and CI.

Read docs/GDD.md, docs/GDD-GAMES.md, milestones and acceptance tests. Preserve original assets/identity and Free 3/PRO 10 contract; no real entitlement or public Android build distribution. M7 physical QA and commercial gates are separate. Existing capture scripts cover 12 shell and 54 game states; fixtures must be labeled.

Actual screenshots: docs/screenshots/ with source provenance, separate from device QA. Manual AI Project Review dispatches a private review in game-mobile-builds using PRIVATE_REVIEW_DISPATCH_TOKEN or by direct private workflow launch. Do not publish Android artifacts or modify signing/monetization without explicit authorization.

## Handoff — first Copilot review (2026-12-07 UTC)

First static and visual review completed; [private report](https://github.com/pitinga/game-mobile-builds/blob/main/docs/ai-reviews/game-retro-arcade-mobile/latest.md). Findings are candidates for validation, not runtime reproduction or release approval. Keep detailed security findings and reports private. P0 remains the latest stable Godot baseline (currently 4.7.2), including engine, export templates and CI.

- P1: reproduce RV-001 (G07 timeout/capture precedence), RV-002 (settings without effects), RV-003 (save error reporting), RV-004 (G10 touch discoverability), RV-005 (presentation/model coupling).
- P2: resolve RV-006 stale README and refine prototype art, compact HUDs and catalog density.
- P1: review all current screenshots per title, including pause and fixtures, via private Retro Arcade Visual Review; retain one report for G01–G10 and a separate shell report. M7 device QA, commercial and licensing gates remain open; initial Copilot found no confirmed P0/P1 defects (local priorities here are planning priorities).

Before implementation: map the work to the existing private MGS backlog, reproduce findings, preserve product contracts, add regression evidence and refresh affected screenshots. Do not activate monetization or publish builds. Follow-up review only after tested changes; physical Android QA remains a separate gate. No issue acceptance is implied.

## Active handoff — RIVER RΛID pilot (2026-12-07)

**Current focus:** only G01 / river-shooter (display RIVER RΛID, U+039B). Read [visual specification](RIVER-RAID-VISUAL.md), [development plan](RIVER-RAID-ROADMAP.md), and revised G01 in GDD-GAMES.md first. Premium Remaster 03 with controlled scene density; classic river navigation, boats/helicopters/jets, destructible bridge and narrow rectangular in-river FUEL. Single touch held in playfield = continuous fire; horizontal drag steers, up/down drag changes scroll speed, release stops new shots. No bottom controls. FUEL refills by overlap duration, not a one-shot pickup. Test speed return/refueling with release; no fixed balance values yet. The current implementation is still the older Canyon Wings model; do not claim this design is implemented. R0 documentation completed; start R1 visual prototypes, then R2 interaction and R3 simulation. Prioritize one meaningful commit/CI validation per cycle. G02–G10 preserved, no new work on them until G01 acceptance and selection review. Other project backlog remains intact. No publication, entitlement change or MGS status change.

Full individual visual review completed: [run 47744726902](https://github.com/pitinga/game-mobile-builds/actions/runs/47744726902), 11 reports / 66 images, [G01](https://github.com/pitinga/game-mobile-builds/blob/main/docs/ai-reviews/game-retro-arcade-mobile/visual/G01.md) and [shell](https://github.com/pitinga/game-mobile-builds/blob/main/docs/ai-reviews/game-retro-arcade-mobile/visual/shell.md). Findings concern the old baseline; revalidate applicable observations. No physical Android QA or trademark clearance. The former recommendation to replace G01 display name is superseded by user selection for prototype only, not legal approval.

## R1 accepted / R2 candidate — 2026-12-07

R1 closed by owner. Read RIVER-RAID-VISUAL.md §8 for approved narrow banks, paired bridge/road constriction, both viable branches and horizontal jet. R2 branch implements one-finger gesture capture, full-height G01 field, compact functional HUD and candidate speed response. Actual classical mechanics and refueling remain R3; final art remains R4. R2 tests added to M3, pending CI and device playtest. No release, new monetization or change to other titles. See RIVER-RAID-ROADMAP.md R2 checkpoint; merge only on successful validation. Current docs/screenshot PNGs still describe historical captures, not updated candidate gameplay.


## R2 audit follow-up — 2026-12-07

Owner requires all three game-development plugins on each cycle. Prior R2 CI green at 1c80751; remediation candidate in the same PR #16 addresses RR-001 to RR-004 and RR-006 and evaluates RR-005 (retain fixed view for now; adaptive extent and fairness in R3). Review the audit matrix in RIVER-RAID-ROADMAP.md. New viewport integration tests and lifecycle/precision regressions must pass the existing CI before merge. Device ergonomics, native touch hardware, persistent updated screenshots and performance profiling remain pending. Next: R3 geometry/bridge, temporal FUEL, classic enemies and solver; no other titles or commercial changes.


## R2 validated and merged / R3.1 work in progress — 2026-12-07

R2 PR [#16](https://github.com/pitinga/game-retro-arcade-mobile/pull/16) merged as [a4ee9c8](https://github.com/pitinga/game-retro-arcade-mobile/commit/a4ee9c8e7895d9528a45f4a25c37d4d21bd4cb86) after the exact corrected HEAD d9c901f passed [CI 47903491346](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/47903491346). Job 146922238515 logs confirmed M1–M6 zero failures, R2 gesture cases zero failures, 66 generated captures, ARM64 debug APK and identity/QA guards. The original trigger delay was not diagnosed. RR-001–004 and RR-006 automated remediation passed; RR-005 remains an adaptive-camera/fairness design dependency. No physical Android QA or final art approval implied.

R3.1 started on work/g01-r3-geometry with an isolated seeded world-geometry candidate and M3 headless tests (1000 seeds distributed over sectors 1/3/8, two lateral interval witnesses at conservative steering and maximum scroll, thin banks, contiguous land roads and symmetrical flat bridge span). The module is not yet connected to the live model/render/collision pipeline. Test execution NOT RUN locally (Godot unavailable); no new CI claimed. Geometry values are provisional, not balance approval. Next integrate model/collision/render, destruction-only span state, safe fork traversal, RR-005 camera decision and negative/real-input cases; retain R2 and legacy G01 regressions until consciously migrated. Temporal FUEL, enemy changes, checkpoint and full solver remain subsequent R3 slices. No changes to G02–G10, commercial gates or issue states.

References consulted for this cycle: GodotPrompter godot-testing and 2d-essentials; Awesome Gamedev Agent Skills procedural-gen and godot-gdscript-headless-testing; Awesome AI-Built Games current README (ClaudeSpace, top-down shooter in Phaser; Pong Arcade, touch on mobile; Quasar Saz, Godot action game). Applied data/render separation, owned RNG, deterministic seed sweep, conservative reachability and headless checks in the existing harness. Catalog descriptions only, not played or used as code/assets. No new dependency.


## R3 integrated candidate — 2026-12-07

Implemented R3.1–R3.4 in the existing fixed-step G01 pipeline: seeded river/real island, symmetric road and destructible span, time-integrated rectangular FUEL, boat/helicopter/horizontal jet, continuous projectile and enemy collision intervals, checkpoint and score ledger. Only G01 changes; final art R4. The fixed 360×640 logical view is retained deliberately for equal anticipation on tall displays (RR-005); do not stretch or expose extra hazards based on device aspect. Physical ergonomics/performance remain R6. Provisional balance: fuel 36×76, rate 48/s, drain 4/5/6/s, bridge 500 points, boat/helicopter/jet 60/100/150. Destroyed FUEL gives no score; death restores the same sector and obstacles, but reward IDs remain counted; bridge destruction is required before sector completion and fuel carries. These values require playtest, not historical parity.

Tests: preserve R2 viewport gesture cases, G02–G10 regressions, replace legacy G01 instant pickup/distance completion assertions with temporal/bridge contracts. Geometry seed checks, 3000 fuel-budget checks, 24 full live keyboard agent routes (both fork sides), swept collision and deterministic replay. Geometry and fuel budget are analytical witnesses; the live agent is representative, not proof over all input/seed combinations. Godot is not installed in the local sandbox; CI must pass on the exact candidate SHA before integration. No physical QA, no final art, no release. Three required plugins consulted: GodotPrompter 2d-essentials/godot-testing; Awesome Gamedev Agent Skills procedural-gen/godot-gdscript-headless-testing; Awesome AI-Built Games current catalog (ClaudeSpace, Pong Arcade, Quasar Saz descriptions; no copied code, assets or playtest claim).

Static review follow-up: chronological fuel integration precedes shot rewards, collision ties are fatal, FUEL/objects reserved farther from island transitions, geometry sweep expanded to 1000 seeds per sector (1/3/8), live test steering brakes using its actual acceleration. Exact candidate CI required.
