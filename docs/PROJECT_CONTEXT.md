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
