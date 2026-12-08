# Project roadmap

Current scope: exclusive G01 pilot. [Detailed R0–R7 roadmap](docs/RIVER-RAID-ROADMAP.md) · [Visual production plan RV01–RV08](docs/RIVER-RAID-VISUAL-REFORMULATION.md) · [Binding art target](docs/visual-targets/G01/ART-TARGET-DECISION.md) · [Handoff](HANDOFF.md). This root index summarizes, not a competing backlog.

| Work | Status |
|---|---|
| R0–R5 | Technically integrated |
| R6 | Open; RV01 and RV06-A accepted, 17.5% weighted; art concept approved |
| RV02 archive | P0 transfer verified in PR #23; merged on main; original SHA-256 verified |
| GAME-P0-01 | Implemented and locally tested on the candidate; Android QA pending |
| RV06-A | Compact illustrated catalog and direct G01 session; owner fidelity approved |
| RV02 slice | Pending; archive verified |
| RV03–RV05 | Pending; modular sprites, scenery, FX |
| RV06-B | Pending; remaining HUD and menus |
| RV07 | Pending; regression and device optimization |
| RV08 | Pending; owner, focused independent Copilot, Android and legal gate |
| R7 | Deferred; re-evaluate other titles after G01 |

The detailed plan owns weights/dependencies and acceptance evidence. No parallel roadmap; keep this index and central portfolio roadmap aligned. No publication.


## RV06-A implementation candidate — 2026-12-08

Owner-approved R1 consolidated PNG was merged via PR #23 at 539cb2d and read back with original SHA-256. Separate exact approved catalog concept [archive](https://github.com/pitinga/game-retro-arcade-mobile/blob/9615828f1edd90d41bfa6f62420f14c1bb0326ee/docs/visual-targets/shell/RV06-A/catalog-approved.png) at immutable commit 9615828f1edd90d41bfa6f62420f14c1bb0326ee, 1,702,995 bytes, SHA-256 a0399f321a9aea02fbc2e0f4bf191894b63907f22a83621e95f6c547f5ea3f9b, verified committed read-back; main merge pending. Five private transport chunks verified and moved to trash. Implemented candidate native two-column illustrated cards, original sunset/joystick header, compact settings/access chips, G01 hero and details hierarchy, accessible native buttons and existing record/difficulty navigation. Illustrations are original shell-only vector previews, not screenshots or final R7 asset families; G01 gameplay art remains RV03/RV04. Preserve existing localized refuel instructions until independent GAME-P0-01 implementation; no gameplay changes, no monetization, no new dependencies. Existing CI gates retained and capture inventory expanded by 6 alternate-language catalog/detail renders (96 total, 15 shell / 81 game, 31 G01); update final private review inventory before dispatch. New M1 bilingual catalog/navigation/accessibility checks and M3 art identity check. Consulted GodotPrompter responsive-ui/godot-testing, Awesome Gamedev Agent Skills game-ui-ux, Awesome AI-Built Games game-discovery and live catalog (Plug & Prosper/Godot, Oyster Arcade collection presentation, Cookiesaner curated assets; not played). Followed previously documented RV01 references; no outside assets or style changes. CI, actual captures, owner fidelity review, physical Android and merge pending; RV06-A not closed, weighted progress remains 10%. PR #22 LTS policy still separate; reconcile before merge if necessary.


## Owner acceptance — 2026-12-08
RV06-A visual fidelity explicitly approved by owner after reviewing compact catalog. Exact approved runtime d8c75dc71d599d965b608dec61e466be200db436, archived capture checkpoint 7c155b5cf9ac367ddc2d8af2578efc348e8f6061; exact-head CI [48175326528](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48175326528) succeeded. Visual weighted progress 17.5% (RV01 + RV06-A). Physical Android QA remains open, no publication. Next RV02 modular hero slice, separate branch/PR; no changes to approved catalog or gameplay. Historical earlier status entries are superseded.


## RV02 first implementation candidate — 2026-12-08
Branch `feat/g01-rv02-hero-slice`, stacked on approved RV06-A PR #24. Initial original editable SVG aircraft and FUEL modules retain existing atlas frame positions, 256x192 source and logical footprints. Water tile remains 64x64, with deterministic low-contrast currents. Renderer adds land-only material clusters, span-only steel detailing and HUD trim; model, controls, scores, collision, other games and shell unchanged. This is a preliminary candidate, not accepted visual fidelity. The exact approved target is archived; direct pixel inspection of target and actual native-size renders has not occurred in this cycle. Existing M1–M6 and paired bridge capture gates must run; no local Godot execution or physical QA. Next inspect actual V04/V06/V07/V08 renders against target, compare 2x/3x density and refine art before owner gate. Consulted GodotPrompter 2d-essentials/godot-testing, Awesome Gamedev create-game-assets, Awesome AI-Built Games current catalogue (ClaudeSpace, Quasar Saz, Pong Arcade descriptions only), governance docs-sync-audit/update-implementation-plan at pinned revision 8d5f0a6. No third-party assets or dependencies. RV06-A approved; progress remains 17.5%; RV02 in progress. No publication.


## RV02 target-driven refinement — 2026-12-08
Directly inspected the archived original 14-panel PNG at blob d4cf269d2ddab10510820a52475efe9ee9e00431. V04/V06/V07/V08 reference has deep blue textured water, vivid yellow/gold aircraft with red wing accents, red longitudinal FUEL with white lettering, sunlit green banks and bright steel bridge deck. Refined original editable source atlas accordingly (FUEL lettering is vector paths rotated inside its fixed frame, not a font or copied reference pixels). Fixed screen-grid material jitter by anchoring terrain accents to world coordinates; increased bridge-pair regression coverage from three sampled pixels to the interior horizontal bridge band outside the span, with two-pixel raster tolerance. Added atlas gutter and red FUEL palette checks. First candidate run 48177772639 observed M1–M6 and captures successful before APK export completion; do not equate that with new HEAD validation. No local Godot or network clone in sandbox; actual revised render comparison, 2x/3x evaluation, exact new CI, physical QA and owner fidelity acceptance remain pending. Weighted approval 17.5%. No model, shell, collision, controls, monetization or release change. PR #25 remains draft stacked on #24.
