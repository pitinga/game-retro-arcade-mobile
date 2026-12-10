# RV04 — approved original native capture archive

- Approval: owner explicitly approved consolidated gallery on 2026-12-09.
- Scope: ten fixture states (open river, static repeat, water wrap before/after, approach, bridge intact/open, fork approach/interior/exit) at 360×640 and 1080×1920.
- Runtime source: [9040dae](https://github.com/pitinga/game-retro-arcade-mobile/commit/9040dae58ed8218141dca364bb35bb93ace56368).
- Original [evidence fa5d64e](https://github.com/pitinga/game-retro-arcade-mobile/tree/fa5d64ef9365c6a6d3698e5f193373e051b538e7/docs/screenshots/review/rv04); [approved gallery checkpoint](https://github.com/pitinga/game-retro-arcade-mobile/blob/f3a87ae9ba1f7301105d1bee240c2b81c590341c/docs/screenshots/review/rv04/REVIEW.md).
- Godot 4.7.2 / Xvfb; [native capture CI](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48434876641), [runtime M1–M6 and ARM64 CI](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48434885630).
- All 20 original PNGs independently SHA-256 and dimension verified before archival; original Git blobs and manifest preserved without regeneration or recompression. Final archive read-back matched all 20 PNG blobs and manifest at 1a09942; PR #27 integrated at 5f66023 after CI 48437151398.
- 26,970 safe-lane samples without failures; bridge outside-span tolerance differences 0 at both densities (inside 3336/30168 pixels); frozen-frame duplicate intentionally retained as test evidence. These are deterministic frames, not physical Android or exhaustive live routes.
- Owner approval covers scenery fidelity; later effects, HUD, performance, independent review, legal and release gates remain separate.

[Approved gallery](REVIEW.md) · [SHA256SUMS](SHA256SUMS)

| File | Dimensions | Bytes | SHA-256 | Git blob |
|---|---|---:|---|---|
| [approach-1x.png](approach-1x.png) | 360×640 | 94729 | `8f33c8367d130800877b90d3ce66bd6c4db3190cd5734f5ca1e0ba03767613cc` | `612aeec8c719ee81199e055889d2dbc82fefe226` |
| [approach-3x.png](approach-3x.png) | 1080×1920 | 178573 | `0287dc536f83f7dcb570bca8cc458e07f052af904846b0652f1596cdc9b8b4c0` | `5e2e327855677898111cc5440d2a026b26f6d0d9` |
| [bridge-intact-1x.png](bridge-intact-1x.png) | 360×640 | 92208 | `99c32f126cb56f47e824497a3336586be3506fa7fd4694d3d437e08cbc7cebb3` | `19f330e46d1707d3f6230a1e9160aa0536497323` |
| [bridge-intact-3x.png](bridge-intact-3x.png) | 1080×1920 | 173772 | `0dea5e2841edcecc0ec7982bcb23584d430818a1f6dbadbb19a7f7e90dfed67c` | `968d414e918f5445b6bd933bc5b2b5842042741f` |
| [bridge-open-1x.png](bridge-open-1x.png) | 360×640 | 93826 | `6cea6072d68f096dccddb04fe0f9cfed273301757a91bf571ec79b6c818dc482` | `f8d6c2018a99123c6eb96398f9a8bb8356edc4ea` |
| [bridge-open-3x.png](bridge-open-3x.png) | 1080×1920 | 175879 | `b1639136e53a3550394b7c3008023dfb033881abec96bf5502c7ac4661689048` | `89228bc5c7154cffb8be5b3787d6c577f7b442a0` |
| [fork-approach-1x.png](fork-approach-1x.png) | 360×640 | 111303 | `dc804b2aa9e9201a613189669de10c8840242f4f363102d619c35fc3fd0300f1` | `7bf5ead47d9922b0d1dc81167af1848c1ba3fb28` |
| [fork-approach-3x.png](fork-approach-3x.png) | 1080×1920 | 193876 | `88241a7319c4659dbacf700853997959821fa48cb504460af791717f307afd79` | `75ae0f60a366f88de8eebe971209b35aec0d225b` |
| [fork-exit-1x.png](fork-exit-1x.png) | 360×640 | 110123 | `41e588a4b2f516e6db566f7fc7508c49fd508bc7304a853fd6217476b8ffca00` | `1fd0194dab1265273de1f37bf46dcd011f61ba34` |
| [fork-exit-3x.png](fork-exit-3x.png) | 1080×1920 | 189791 | `3001002edb0f4b2dc72ca913e45fe5ef44f89c30e49f7c8e8a404213c532b570` | `3a398a0a990f50eec774eaddde25cb597e5423a5` |
| [fork-interior-1x.png](fork-interior-1x.png) | 360×640 | 111016 | `1df6e8140ab5b5b465f05223d5d9f88d17b803f993e77a217132cc27bf397259` | `6245837da6ab1beba3cb6e39842920eae845d630` |
| [fork-interior-3x.png](fork-interior-3x.png) | 1080×1920 | 192665 | `583c5b303b2992d3273907ac91c75310a37743076221b43172205a4f7f943a93` | `2826d73e929f6f94f4cdf19f114a3546ea994b11` |
| [open-1x.png](open-1x.png) | 360×640 | 111941 | `bbb05097cb4e6f0c3115b16710df9258cf7a2df4c5f4b57956a1fc4157c63241` | `c631cdb2bfb31f91a8eb5d08b95ebfc865dc4ed6` |
| [open-3x.png](open-3x.png) | 1080×1920 | 190782 | `da90342baca295b10b200c988ac98ecf9829f5572e3eee662c20c3064e78da3f` | `45451d1aa5516a1dfefa5d0337fe667e05850546` |
| [scroll-after-wrap-1x.png](scroll-after-wrap-1x.png) | 360×640 | 113816 | `47f503436473e35c65fe8fe58b4cfa5c73596001f485cb1785075cd2c8ceef8c` | `ea34199fbfbc9645fc36479ff396e5c775845ad5` |
| [scroll-after-wrap-3x.png](scroll-after-wrap-3x.png) | 1080×1920 | 191577 | `6deaa7a45a70750237b422d5ab95706a4da708c4f80951199f1126b930dcbc21` | `acb074baaed8d9028ca08bba14a7b6f643ee9718` |
| [scroll-before-wrap-1x.png](scroll-before-wrap-1x.png) | 360×640 | 113747 | `8c1c91ec890fdde45a184a9c88a9d4515b777d0d149d58e549686cb954330f73` | `ba35c72543d04d62b469e11e758c8f2dbd1a8ace` |
| [scroll-before-wrap-3x.png](scroll-before-wrap-3x.png) | 1080×1920 | 191452 | `8f42c18377759fb95cf43f3bef7c44adadc83a0ac1955b8600d56d4a886a119f` | `2f9307c1c2fdc819e4ce0f8f64524eea348d309b` |
| [static-repeat-1x.png](static-repeat-1x.png) | 360×640 | 111941 | `bbb05097cb4e6f0c3115b16710df9258cf7a2df4c5f4b57956a1fc4157c63241` | `c631cdb2bfb31f91a8eb5d08b95ebfc865dc4ed6` |
| [static-repeat-3x.png](static-repeat-3x.png) | 1080×1920 | 190782 | `da90342baca295b10b200c988ac98ecf9829f5572e3eee662c20c3064e78da3f` | `45451d1aa5516a1dfefa5d0337fe667e05850546` |
