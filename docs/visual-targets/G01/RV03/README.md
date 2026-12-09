# RV03 — approved original native capture archive

- Approval: owner explicitly approved consolidated gallery on 2026-12-09.
- Scope: aircraft neutral/banks/reduced, boat, three helicopter phases, both jet directions, FUEL approach/refill, bridge intact/open (14 fixtures, 28 PNGs at 360×640 and 1080×1920).
- Runtime source: [8432e58](https://github.com/pitinga/game-retro-arcade-mobile/commit/8432e587f5ffa3ece1b1609b9fba2fac5dfe3a71).
- Original evidence: [c7d4d92](https://github.com/pitinga/game-retro-arcade-mobile/tree/c7d4d92397da89666eddcc1beef633db10c5ec4e/docs/screenshots/review/rv03); [approved gallery checkpoint](https://github.com/pitinga/game-retro-arcade-mobile/blob/baad20a4bb4ee650675b5ed7b2986b0950e6a62f/docs/screenshots/review/rv03/REVIEW.md).
- Native Godot 4.7.2 / Xvfb, [capture run 48430381461](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48430381461); [runtime CI 48430389075](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48430389075).
- No regeneration or recompression. Original Git blobs and SHA-256 manifest copied unchanged. 20 unchanged PNGs previously SHA-256 validated by migration; eight new PNGs independently verified. Final archive read-back matched all 28 PNG Git blobs and manifest at 01a629c; PR #26 integrated at 919b3a4 after CI 48433153362.
- Bridge pair: outside-span tolerance differences 0 at both densities; inside 3336 / 30168 pixels. No change to model/collision/indestructible FUEL. Deterministic fixtures, not physical Android or live-route certification.
- Owner approval does not cover later FX, scenery, HUD, legal or publication gates.

[Approved gallery](REVIEW.md) · [SHA256SUMS](SHA256SUMS)

| File | Native dimensions | Bytes | SHA-256 | Git blob |
|---|---|---:|---|---|
| [boat-1x.png](boat-1x.png) | 360×640 | 112617 | `770d98964294c9ebc3c3091f8ad07f2ceb3c454428316ce9332f0e623378b2c0` | `9cea53968491db03b6451520e93b50d77af58f8c` |
| [boat-3x.png](boat-3x.png) | 1080×1920 | 182721 | `db9a86eb0f816a77a5797d6c823c865b6db65c1adc5de48b11c817fc22f94cda` | `4afc2f8729784857e6aa9a97258b0104941cf986` |
| [bridge-intact-1x.png](bridge-intact-1x.png) | 360×640 | 103185 | `163f219da835c1517a73335fee4c84e09711118e214a295f0ab860058e77f646` | `e7a536dd81ab035fa7b48d4cb8b6d4ba732ea25f` |
| [bridge-intact-3x.png](bridge-intact-3x.png) | 1080×1920 | 187991 | `a24c43959cbe32104cd7f730c23fa4f267c2e7018d27f54c9cd07d75e5b36e67` | `3995cf20ea9cb114852711a47e2d6e905b58413b` |
| [bridge-open-1x.png](bridge-open-1x.png) | 360×640 | 103896 | `a8869dedb57f939f5f5209a32dcc4dc8b5e609b71c6de0ee3ac5ad34ce2c61e5` | `18b2f365668f5d8ba734c0f743562282970a4eba` |
| [bridge-open-3x.png](bridge-open-3x.png) | 1080×1920 | 188949 | `b643a18313ffd13ad9e81265baaf4185f504ed9376bca0ec8a48f69a36c5e8f8` | `75b155abaeb25b50bdd880ce58c18d83a5473e2c` |
| [fuel-approach-1x.png](fuel-approach-1x.png) | 360×640 | 112905 | `368d6fb81f359c520a7df40169da46428b79decc550a5b499240173c4091e2c2` | `b8e9a7a771dda6f56d2f7b85aa08a28330480f83` |
| [fuel-approach-3x.png](fuel-approach-3x.png) | 1080×1920 | 184983 | `d268389988b8cbd8add2452a30f1a3320abd97c95a0567b45213529022be0ef2` | `5b84723005fd8caa3fad6328dd4ba489dc49a249` |
| [fuel-refill-1x.png](fuel-refill-1x.png) | 360×640 | 114705 | `5623aacf1dac3da6f1882ba2ae820d39eecb1b485068afa731c3043e861f6d92` | `8f972b8d1e4dd7834f4a4791f400e8f61260aeee` |
| [fuel-refill-3x.png](fuel-refill-3x.png) | 1080×1920 | 187315 | `4bce8467e44432bc92312e386e3307f1a4ff462b3e9e78a0e97806c6dc549f96` | `b78c5ea35477400638c2ad2cf9dab1b3d2e30fdf` |
| [heli0-1x.png](heli0-1x.png) | 360×640 | 112243 | `a2c407b76c663b47cd84b3e4499578b22acd8cfe55097f35548278a489f16804` | `ec61f0f95bd05e86e72c314e9ef9b70c71b5f956` |
| [heli0-3x.png](heli0-3x.png) | 1080×1920 | 182175 | `1311a1b10def2232ac5cbd834ff9c7c14ad40b7f449bf226467941bc9b70c6c2` | `d102f3ce1738d0b4878de54306d0939311268d3b` |
| [heli1-1x.png](heli1-1x.png) | 360×640 | 112448 | `35a049c4dae2fef9c1b9d74e4f4b4092af8ee83eebe41966b78dfc5377e43003` | `af25aa78fd50e1cfb4c86e47fd6fb47e6555b6c6` |
| [heli1-3x.png](heli1-3x.png) | 1080×1920 | 182436 | `37c8e47abbd31944735b78be29cfb3f97ef1b9cdfefe6ef648a303e260e7bbb5` | `1f1b4f90e2930f5dfa015f7e04f378dc9c581805` |
| [heli2-1x.png](heli2-1x.png) | 360×640 | 112403 | `c28f21cb6767e182be5fc586931b33441d05ea027b348fc07e19c49d05b7cba4` | `8b0fcef9ac07f583e4aae6cda55fe92304966a37` |
| [heli2-3x.png](heli2-3x.png) | 1080×1920 | 182363 | `d439653d5826ed5025afe01cf3e144f9161a4ee51dc1a29a3417ab6cebe272ca` | `69d6bf7f95dfaffa59f73bda24268eee423f7524` |
| [jet-left-1x.png](jet-left-1x.png) | 360×640 | 112592 | `575f323da358ea7300719d3ed18c8f7a4ac734c380b15406d79d53047868b4e2` | `40bdd7d4464fe963e0467089c1662f0271cc181e` |
| [jet-left-3x.png](jet-left-3x.png) | 1080×1920 | 182882 | `803b08717393749f13f0b168ee741caaf77e27cfe2a00460a3f3374f64e74d9f` | `fa34d3006693fd3c163292ffe5a28e2b0a23c354` |
| [jet-right-1x.png](jet-right-1x.png) | 360×640 | 112564 | `5aa9fc047680130b8f5d8636c8b99824b48f1b751691a1cc99b7cdf02e3ca06a` | `03c73656fac2a9bc8cfc4a1224ffd22388d58129` |
| [jet-right-3x.png](jet-right-3x.png) | 1080×1920 | 182874 | `3a022a6bcf7aeee50cc556ceeac8e17a5681eeaf01e075f45ed37b7a243144a2` | `de6f0d4fa3b04b8c1818af5d00da1bb337cbd533` |
| [plane-left-1x.png](plane-left-1x.png) | 360×640 | 111588 | `383deaf3df52fb9f8be371a7324000c112a9f949a03e75103b9028f6c426a6f2` | `9e307ff1aefb5d146e0930d2cee72a39cc6f968c` |
| [plane-left-3x.png](plane-left-3x.png) | 1080×1920 | 181458 | `b9a90eec0df762094da6870220173424c9c3e4b4931d8eb7a8c860f1d25b2de9` | `fce00a31166697ef637be3da4d05585deb4cfccd` |
| [plane-neutral-1x.png](plane-neutral-1x.png) | 360×640 | 111676 | `0c44678ad711c35c4e235716fc505276ff52b4af1dba4845ae25233cb8e249c3` | `25e9e65e009c976877950d93d76125f6ee50fd6a` |
| [plane-neutral-3x.png](plane-neutral-3x.png) | 1080×1920 | 181562 | `6fd2ad7e3dbcfa9f62e9d4f760b2c616bd56ea67a7b6c1dcc7f0a1a9896c6d1b` | `98e9bf9610134f0b2f936c6334498260ffd89fd9` |
| [plane-reduced-1x.png](plane-reduced-1x.png) | 360×640 | 111543 | `923579e500a986c4d4403b660b918ec9b94bc360e8c5a1b61560e9df7e483a2b` | `543f21b6a75a28f89015469f4c0fc0729de687b0` |
| [plane-reduced-3x.png](plane-reduced-3x.png) | 1080×1920 | 181078 | `855a2a7644f097e675e49f4d5737a4ec01a72b2d7a5826e1b928d31587bb7ffa` | `15cf9957a5b795c47d92b1c8ce89f97249798506` |
| [plane-right-1x.png](plane-right-1x.png) | 360×640 | 111545 | `da180eacc8ac8b3d0677facb84a0d0bbd7866c4d8f0df98568bfaa2e4a67692c` | `cc4b0af918ff10a558fa3f0b620e140586a1830a` |
| [plane-right-3x.png](plane-right-3x.png) | 1080×1920 | 181421 | `5ba09c024960141a666af56a8d6065b870837226f3b85869bb3953cdd31d2473` | `29345a82216c6056ce3f5b6a7899d31cac4b03df` |
