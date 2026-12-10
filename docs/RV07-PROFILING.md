# RV07 — reproducible regression and profiling protocol

Baseline main: 413fb05db56d9ec5039772866d37b85ecbf1efe0, following owner-approved RV06-B PR #29 merge 7698306. Godot 4.7.2 stable confirmed via official latest release API; keep GL Compatibility and current export contract. No runtime optimization until measurements justify it.

## Automated evidence

Existing M1–M6, geometry/fuel/route regressions, 96 shell/game captures and ARM64 export remain. Existing frozen sector-8 low-fuel fork fixture now warms 30 redraws then measures three batches of 120 redraws: mean, nearest-rank P95/P99, max elapsed redraw wait, peak draw calls, static memory and reported video memory. Desktop Xvfb software renderer timings include synchronization/scheduling; do not interpret them as phone FPS or isolated CPU/GPU time. No absolute timing gate on shared runners; compare same machine, engine, seed and fixture. Zero/unsupported video memory is not proof of zero consumption. CI checks telemetry presence, approved archive manifests and all 66 native PT/EN UI states. No generated build or PNG uploaded publicly.

## Physical Android gate (not executed)

Record device, SoC/RAM, OS, APK SHA/build variant, renderer, resolution, effects/music/reduced-motion settings, ambient conditions and battery. Use identical seed, input trace and three runs before/after; 15 min gameplay plus pause/resume/restart, 60 FPS target, P95 <=16.67ms, P99 <=33.3ms, thermal/battery, peak draw calls, memory and APK size. Check safe areas, TalkBack, touch, audio and lack of central low-fuel message. Report actual values and limitations; no physical-device certification from Xvfb.

## Next

Inspect baseline telemetry and exact-head CI; identify measured hotspot, only then change production code if justified, repeat identical measurements and compare actual images. Preserve prior owner approvals and 5/5 artistic gate. RV07 remains open; no new approval or release.
