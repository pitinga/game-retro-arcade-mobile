# G01 — Historical River Raid references and port feasibility

2026-12-10 — Reference-only archive for study. The owner requested the original manual and code, raised landscape as a possible collection-wide standard (not approved), and suggested small visual alternatives rather than literal reproduction.

## Primary historical references

- [Activision original 1982 manual, HTML transcription](https://atariage.com/manual_html_page.php?SoftwareLabelID=409). Verified page identifies Activision AX-020-03 copyright 1982. Covers control, fuel, scoring, bridge and life-loss checkpoints.
- [Original manual scans, AtariAge](https://atariage.com/manual_thumbs.php?SoftwareLabelID=409).
- [Downloadable manual PDF listing, OldGames](https://www.oldgames.sk/en/game/river-raid/download/4808). Listing verified; PDF contents not independently downloaded or inspected here.
- [Annotated 6502 disassembly, Thomas Jentzsch v0.9 dated 2001-08-13](https://github.com/johnidm/asm-atari-2600/blob/6ac91715a4a837987f545c6172489dd6a96849a3/riverraid.asm).
- [Raw disassembly at exact commit](https://raw.githubusercontent.com/johnidm/asm-atari-2600/6ac91715a4a837987f545c6172489dd6a96849a3/riverraid.asm). Derived from verified immutable GitHub path; raw endpoint not separately fetched.
- [Carol Shaw interview](https://www.vintagecomputing.com/index.php/archives/800), original design rationale.
- [The Strong Museum announcement](https://www.museumofplay.org/blog/preserving-carol-shaws-trailblazing-video-game-career/) (2017): Carol Shaw donated printed original source code and design material. [Additional description of River Raid source listing donation](https://www.vintagecomputing.com/index.php/archives/1701/carol-shaw-donates-collection-to-the-strong). The annotated disassembly is not Shaw's original source listing; no verified publicly downloadable full original author source was found.
- [Stella programmer's guide HTML](https://www.atariage.com/2600/programming/2600_101/docs/stella.html) and [Stella emulator documentation](https://stella-emu.github.io/docs/) for TV timing, non-square display geometry and correct aspect.
- [Godot multiple resolutions documentation](https://docs.godotengine.org/en/stable/tutorials/rendering/multiple_resolutions.html).

## Provenance and distribution boundary

The disassembly was read through GitHub at the pinned SHA. Repository API license metadata is null and a LICENSE file lookup returned 404. The code explicitly identifies Activision copyright. Public availability is not a redistribution license. The manual also identifies copyright. Preserve verified links, commit identifiers and independently authored measurements/specifications, not complete manual scans, ROM bytes, copied code, art, maps or branding in the public project. Obtain appropriate rights before any literal port or distribution. A private reference study is distinct from permission to ship a derivative. No claim of legal clearance.

## Feasibility: behavioral reimplementation in Godot

A near-faithful gameplay reconstruction is technically feasible. Preserve independently specified world rules, speeds/acceleration, relative view geometry, encounter slots/patrol timing, fuel and score/life behavior, seamless streaming, checkpoint semantics and deterministic tests. Do not translate the 6502 source line by line or copy protected visual/audio material. Use original GDScript implementation, art/audio and branding, with current explicit owner exceptions (indestructible fuel, visual tutorial, HUD/audio-only low-fuel warning) unless deliberately revised by owner. Evaluate full-world deterministic replay, emulator measurements with lawfully obtained game, and actual device playtests. No guarantee of exact parity from static analysis; hardware collision and display timing require calibration. Prior benchmark gives normalized estimates, not final parameters.

## Display experiment (proposal, not approval)

Current project uses 360x640 canvas_items / expand, portrait default, with a 360x576 G01 gameplay field. TV presentation was 4:3, distinct from raw 160 horizontal color clocks and scanline counts. Preserve simulation rules, native sprite aspect and the look-ahead window when comparing orientation; do not simply stretch the game. Use same seeded scenario, same aircraft/enemy footprints relative to channel and same motion/pacing; no gameplay change merely because phone aspect differs.

- A: centered 4:3 classic field in landscape, use side gutters for controls/HUD where appropriate.
- B: landscape 16:9 adapted presentation with stable navigable river and intentional side regions; avoid doubling maneuver space or distorting artwork.
- C: portrait 9:16 with corrected geometry, speed, density; retain current touch semantics.
- Capture actual native Godot renders at representative phone sizes for equal world states (open combat, narrow channel, fuel, bridge). Small controlled variants of aircraft size, river width and density; one variable at a time, clearly identify assumptions. Concepts may precede engine captures, but cannot certify playability. Compare live control reach, look-ahead time, enemy encounters and crossing continuity in private APKs before choosing.
- Do not standardize all ten games to landscape or change current orientation yet. Owner only raised the possibility. G01 is the pilot; preserve other games and current catalogue/Free/PRO behavior. No new runtime implementation or new image generated in this checkpoint.

Next: continuity regression and streaming, then matched aspect/scale/encounter experiments. Preserve R1 quality reference and exact historical approvals, revise proportions only with owner approval.
