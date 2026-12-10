# RV07 — reproducible regression and profiling protocol

Baseline main: 413fb05db56d9ec5039772866d37b85ecbf1efe0, following owner-approved RV06-B PR #29 merge 7698306. Godot 4.7.2 stable confirmed via official latest release API; keep GL Compatibility and current export contract. No runtime optimization until measurements justify it.

## Automated evidence

Existing M1–M6, geometry/fuel/route regressions, 96 shell/game captures and ARM64 export remain. Existing frozen sector-8 low-fuel fork fixture now warms 30 redraws then measures three batches of 120 redraws: mean, nearest-rank P95/P99, max elapsed redraw wait, peak draw calls, static memory and reported video memory. Desktop Xvfb software renderer timings include synchronization/scheduling; do not interpret them as phone FPS or isolated CPU/GPU time. No absolute timing gate on shared runners; compare same machine, engine, seed and fixture. Zero/unsupported video memory is not proof of zero consumption. CI checks telemetry presence, approved archive manifests and all 66 native PT/EN UI states. No generated build or PNG uploaded publicly.

## Physical Android gate (not executed)

Record device, SoC/RAM, OS, APK SHA/build variant, renderer, resolution, effects/music/reduced-motion settings, ambient conditions and battery. Use identical seed, input trace and three runs before/after; 15 min gameplay plus pause/resume/restart, 60 FPS target, P95 <=16.67ms, P99 <=33.3ms, thermal/battery, peak draw calls, memory and APK size. Check safe areas, TalkBack, touch, audio and lack of central low-fuel message. Report actual values and limitations; no physical-device certification from Xvfb.

## Next

Inspect baseline telemetry and exact-head CI; identify measured hotspot, only then change production code if justified, repeat identical measurements and compare actual images. Preserve prior owner approvals and 5/5 artistic gate. RV07 remains open; no new approval or release.

## Baseline result and optimization candidate

Exact baseline 80f8d29 passed CI 48463212064: 96 general captures, 66 UI fixtures, approved archive SHA-256 checks, M1–M6 and ARM64 APK. Three capped batches mean 17.611/17.614/17.574 ms, P95 18.088/18.059/18.056 ms, P99 18.391/20.575/18.357 ms; 41 peak draw calls; static ~39.78 MB, video 15,961,333 bytes. Desktop synchronization may dominate; no measured CPU hotspot yet. Candidate shares identical float64 wave values among five bank ribbons (80% fewer sine evaluations in that specific loop), caches HUD state including locale, rounded fuel, raw low threshold, refueling, overlay visibility, score and lives. No cache grows with distance. Same-runner uncapped before/after benchmark and 66 PNG byte comparisons report differences for review; do not claim pixel equality until checked. No device performance gain asserted. Retain candidate only if justified by comparative evidence and correct visuals.

## Investigation of candidate CI 48464527027

The paired PNG hashes differed 66/66 because the UI fixture did not explicitly control the seed: app._start_game uses the default configure seed derived from the wall clock. This explains a confounding variable, not proof of the sole cause. Paired wall-wait average 17.650 -> 17.987 ms and average P95 18.204 -> 20.319 ms did not establish a gain. Revised identical scripts in both worktrees fix seed and presentation, compare decoded RGBA (all channels) with strict equality and report changed-pixel count/bounds, fail on differences. Direct _draw CPU timing and unchanged-HUD microbenchmark separate submission from synchronization; explicitly report runtime VSync and max FPS. Still no Android measurements. No further production changes before evidence.

## Validated paired results

Exact candidate bc1e554e88ed6302c109944375805b2a126562c6 passed [CI 48465817805](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48465817805). Same-runner paired baseline 80f8d29 vs candidate, explicit max_fps=0, vsync=0, low_processor=false. HUD 20,000 unchanged sync calls 112.604 -> 12.219 ms (-89.15%); CPU draw mean across three batches 3.4463 -> 3.3547 ms (-2.66%); elapsed frame wait mean 10.7570 -> 10.8030 ms (+0.43%, no meaningful improvement demonstrated). Peak draw calls 41 both, reported video memory 15,961,333 bytes both. 66/66 native UI images exact decoded RGBA matches, M1–M6, 96 general captures, approved archive SHA-256 and ARM64 export passed. Retain both bounded optimizations; no Android FPS, thermal, audio or independent art score claimed. Physical Android and independent review remain mandatory RV08/R6 closure gates; no publication. Owner instructed to proceed with integration. RV07 technical work validated, integration pending exact documentation-head CI; 95% technical, 85% integrated until merge.
