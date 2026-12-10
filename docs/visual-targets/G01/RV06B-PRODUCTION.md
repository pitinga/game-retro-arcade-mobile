# RV06-B — native HUD and session menus

## Mandatory artistic fidelity gate — 5/5

Owner decision (2026-12-09): artistic fidelity must score **5/5** against the approved visual reference for RV06-B and subsequent visual gates. No averaging away deficient panels: composition, proportions, palette, typography, iconography, materials and visual hierarchy must match the approved direction with no material unexplained deviation. Compare actual native Godot renders side by side, not mockups; technical CI is necessary but does not certify art. Preserve gameplay, accessibility and explicitly approved adaptations; any necessary visual departure requires owner approval. Previous explicit approvals remain valid; do not reopen them automatically. A reviewer score is qualitative and does not replace owner acceptance.


RV06-A catalogue and details remain owner-approved and unchanged. RV06-B uses the same approved art direction and native Godot controls.

| State | Candidate contract |
|---|---|
| HUD | 64u fixed; score, lives, fuel and pause; low/refuel text and non-interactive semantic labels |
| Tutorial | Compact original branded preview and five concise control/route instructions |
| Pause | Current sector/score/lives/fuel; resume/restart/catalogue |
| Confirmations | Cancel first, restart/exit explicit, no unintended storage changes |
| Result | Actual score, cause, sector and stored best; new best only after successful persistence |
| Locales and fit | 360×640, 360×800, 411×890 × PT/EN; 52u actions and 48u pause, modal focus loop |

66 native screenshots expected; runtime CI retains existing 96-capture check. Xvfb fixtures are not physical Android, dp or screen reader certification. No new artwork, controls, mechanics, entitlement or publication.

## RV06-B HUD and menus production candidate — 2026-12-09
Owner approved RV05 and explicitly requested completion of RV06-B; approved weight remains 77.5%, 85% after RV06-B acceptance. RV05 PR #28 merged at 2e51e4dbdfc1e2973634b7239eb05103c5a0a4fb; final CI 48440126117 passed. Candidate scope is G01 session UI only: original gold/blue framed HUD inside 64u, full numeric score (no truncation), clear fuel fill/low/refuel and simultaneous low+refuel text and semantic names, 56×48u native pause with visible focus; compact branded native tutorial, pause with current stats, safe-first exit/restart confirmation, result/new best and persistence-error states. Existing RV06-A catalogue/details helpers unchanged; native actions retain 52u minimum and focus loop; no new controls or changes to model, collisions, inputs, FUEL, scoring, storage policy, commerce, audio, art, other games or publication. M3 adds simultaneous state, pause target/name and action focus tests. New branch-specific 66 actual UI PNG fixtures planned (11 states × 3 requested phone dimensions × both PT/EN); native layout, labels, modal focus, target sizes and saved/failed record outcomes checked. Existing 96-capture regression retained. Consulted GodotPrompter godot-ui, hud-system, godot-testing, Awesome Gamedev game-ui-ux, Awesome AI-Built Games live catalogue, official Godot 4.7.2 stable. No new assets/dependencies. New CI, actual new screenshot inspection, physical safe-area/Android and independent review NOT RUN yet. Next verify runtime and native UI CI, inspect actual screenshots and correct any overflow/readability issues, consolidate owner gallery; after owner approval archive originals and merge, then RV07.


[Consolidated native gallery](../../screenshots/review/rv06b/REVIEW.md).

## RV06-B consolidated visual acceptance candidate — 2026-12-09
Runtime source 2eb723adce123b989cd031224d864625e2fc63a8 passed [M1–M6 and ARM64 CI](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48440912005) and [native UI CI](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48440881685). Evidence 2ef9437be6cb0ff82a9cd67ca83541aa1b52f1b3 changes only 66 PNGs plus provenance and SHA-256 manifest. CI verified exact inventory/dimensions and native layout/focus/semantic labels/minimum action targets for all 66 states (11 × 3 sizes × PT/EN), including actual SessionHost and storage success/failure result paths. Independently read back 19 representative PNGs and verified SHA-256, signatures and dimensions; remaining 47 hashes not independently recomputed. Inspected those 19 screenshots (all 11 PT 360×640 states and eight cross-locale/size examples), no visible clipping; 411×890 text has slight pixel scaling consistent with existing presentation. Simultaneous low/refuel uses explicit accessible name and compact visible "+", with no new gameplay. Menus show cancel-first confirmations, true saved best and correct prior best on persistence failure. The original 64u HUD and aspect-preserving field remain; tall screens intentionally retain letterboxing. [Consolidated native gallery](docs/screenshots/review/rv06b/REVIEW.md) ready for owner fidelity decision; RV06-A unchanged. These are deterministic desktop Xvfb UI fixtures with injected score/fuel, not actual Android safe-area, screen reader, dp/touch or physical device certification. Evidence-only bot run 48441019830 ended action_required; runtime CI passed, final exact-head CI required before merge. Owner approval pending, PR #29 draft; approved weight 77.5%, 85% after RV06-B acceptance/archive. Next obtain owner approval, archive exact originals and checksum manifest without duplication, retire capture writer and integrate after CI; then RV07. No new branch, runtime change or publication in this checkpoint.


[Auditoria de fidelidade](../../screenshots/review/rv06b/FIDELITY-AUDIT.md): technical CI is not art acceptance; corrective iteration recommended before owner approval.
