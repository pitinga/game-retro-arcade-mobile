# RV05 — approved original native capture archive

- Owner approved the ordered native gallery on 2026-12-09; authorized RV06-B next.
- Scope: 24 deterministic presentation fixture states at 360×640 and 1080×1920, covering bank, rotor, wake, shot, impact, bridge, refuel, death, checkpoint and reduced motion.
- Runtime [ac7ef93](https://github.com/pitinga/game-retro-arcade-mobile/commit/ac7ef93f0c9752dbcb3918773cc37b88ffb73837); [source evidence edc4c58](https://github.com/pitinga/game-retro-arcade-mobile/tree/edc4c58c278184225a64251c558db21fd26c9210/docs/screenshots/review/rv05); [approved gallery checkpoint](https://github.com/pitinga/game-retro-arcade-mobile/blob/0c104eefbb4243bdfbe92a1a33ff5ae1b85d246e/docs/screenshots/review/rv05/REVIEW.md).
- Godot 4.7.2 / Xvfb; [runtime CI](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48438599108), [native evidence CI](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48438571531).
- CI checked PNG signatures/dimensions and generated SHA-256 for all 48; 12 representative PNGs independently rehashed, all matched. Remaining 36 independent rehashes not performed in the gallery checkpoint. Original blobs and manifest moved unchanged; archive read-back matched all 48 original PNG blobs and checksum manifest at d36f0e5. PR #28 integrated after CI 48440126117.
- Bridge effects: zero outside-span tolerance differences in all four comparisons; reduced-motion pairs identical at both densities. Timing, pause and cap passed. Ordered frames are not continuous video, full live-route or physical Android tests.
- Approval covers RV05 fidelity, not legal clearance, device performance or distribution.

[Approved gallery](REVIEW.md) · [SHA256SUMS](SHA256SUMS)

| File | Dimensions | Bytes | SHA-256 | Git blob |
|---|---|---:|---|---|
| [bank-left-1x.png](bank-left-1x.png) | 360×640 | 111990 | `07559e88c1fbfce6b8112507608c69f535291f5416262fb8e8784fbe1312c96e` | `9caa909cbf6e6c99eb99765430e99397601aec10` |
| [bank-left-3x.png](bank-left-3x.png) | 1080×1920 | 191177 | `b058c27dbf7a6dbf329df62d44576b06c38cb89b62655b3ed656d81871a5351a` | `265b847ca9ab67437727bb69e08b74c27135c384` |
| [bank-right-1x.png](bank-right-1x.png) | 360×640 | 111981 | `9df174fff62d0e08bfeca0798a47a7e345d1935d4954d0567b507d30ee283cf2` | `708d8da4837f59780189d5a25b95aa001da423e5` |
| [bank-right-3x.png](bank-right-3x.png) | 1080×1920 | 191032 | `49d7752c522ffb6d36546810f2f72f3259db1eb0b82e9f669f07de3045d289c6` | `0da22ef347ad5887988c0bcaf77a7de103e757d5` |
| [bridge-early-1x.png](bridge-early-1x.png) | 360×640 | 95243 | `0d5d21eb95f2ea4f765962f682a0178ffb6b3975b262d6bc198b3f6728cc07dd` | `9ad68147725b308baf18def70bc3f3e7d464f30b` |
| [bridge-early-3x.png](bridge-early-3x.png) | 1080×1920 | 178678 | `8ed2224c6e5f3650e621d3f61e807019da9a8e6851d0d1d429e3ec50d66c2575` | `356f2fe5f487501f09f3ee9cc893f3c7dff2567d` |
| [bridge-late-1x.png](bridge-late-1x.png) | 360×640 | 94596 | `f5425126204354dd8233d46b1560141cd12de2bcbfbcc7638bcff851fc2336a9` | `ddc57c3fb665cfa0b7168724a4afebbd4261728d` |
| [bridge-late-3x.png](bridge-late-3x.png) | 1080×1920 | 177757 | `67279c62ffa7018b7c8ee66817543d5cbb32740ac411f45a0e80e84f32893daf` | `a7350c1e6906d437a965ce5f67be4e0ebdbff2bd` |
| [bridge-open-1x.png](bridge-open-1x.png) | 360×640 | 93988 | `78195fd141b8080b0bb1411eb1df4414ca86f11b1d2d2c7487884f0b3a9245ee` | `9f96d8d300155f0bfc008fdadc98369a24e879e1` |
| [bridge-open-3x.png](bridge-open-3x.png) | 1080×1920 | 176345 | `01f5157f1ff6392457c5820d7a628e908c79a2c1bc8e931f17de3acf83bf1937` | `35279305eb9dfecabb4eb4b7b9c6ef3ea28e9bd1` |
| [checkpoint-early-1x.png](checkpoint-early-1x.png) | 360×640 | 112261 | `9435e188554748c70be167fba37b959a1122696aa4a5976688716cfe1f56a014` | `b7261938e0f9ec808efd435345bd87622269008e` |
| [checkpoint-early-3x.png](checkpoint-early-3x.png) | 1080×1920 | 191927 | `d4120c8593f26737f09d63bbfe7c80b5a3791ba59b8e6449c5e6b5276f39098e` | `6a275953076f8cdeae9e7bed562a2e8c922213b5` |
| [checkpoint-late-1x.png](checkpoint-late-1x.png) | 360×640 | 112281 | `2628ed6ea61dd4d38a131c46821ba7c71f30b81b71c07811a0f98e7e2a8ce4d4` | `b7e782a1c092f149415f09bb5fe7d7e2acd4273e` |
| [checkpoint-late-3x.png](checkpoint-late-3x.png) | 1080×1920 | 191920 | `fd0401ed3c04399b20d024985d7f40a480dea42ec7db71f70c70a2cf13289e34` | `031c8ac47feaee6eadff7f54193f1a077212919f` |
| [death-early-1x.png](death-early-1x.png) | 360×640 | 112288 | `dba401bd8d30d344db39f561bf95261e9f6e0da1da4e35c4c1297bd8ee5b114e` | `e961844d34747e3adfeafb47f56615ff33f84156` |
| [death-early-3x.png](death-early-3x.png) | 1080×1920 | 193018 | `06aa60aabd6d84ff2522a0af132d240b736969b59f48b9a2aacb5208fef726d6` | `514557d011fd0a5f9f8ab34cc4ddded4001c89b4` |
| [death-late-1x.png](death-late-1x.png) | 360×640 | 112291 | `a5fe5d3bd542803acecca331265b1aaf0565c78d34c59531889ff11a9ecef738` | `1d71ef52bdfbe71ac913d8fd7648db2e02e7f869` |
| [death-late-3x.png](death-late-3x.png) | 1080×1920 | 192433 | `a5a49dcb130fc2df1863bbb5fb29974fd7c0f9dda4c070ee1e0b08749d70f075` | `2bfc690dab17808ba082f196540417b8044e09bd` |
| [fuel-active-1x.png](fuel-active-1x.png) | 360×640 | 115014 | `92bf83ce111723fabd5f797630b9731b9a10670a4346b987aa2d543853f70b67` | `e7ad43fb303328c9fb1d24b1a2741f674a989930` |
| [fuel-active-3x.png](fuel-active-3x.png) | 1080×1920 | 196100 | `05f7551cff8ca324581d30ce890df8e4dbbca3c63fcb5c82df0e672b12484aec` | `142136fdc2291bb713c87bc09b52ebcbd51c9f76` |
| [fuel-start-1x.png](fuel-start-1x.png) | 360×640 | 113917 | `e773cfb64e928d07280410e3f6a975bd057dcece7e313504a85587581a2262a6` | `fb1ff2d9363a10a68f6178f3b948228c6b120be1` |
| [fuel-start-3x.png](fuel-start-3x.png) | 1080×1920 | 194708 | `49ae359206457d2e45ef42e38887a6338cb026668a2d20c2f68fada16d1a7f5f` | `a846cdb6ca55e6d17a997d4c5b4e459a3b4f40d7` |
| [impact-0-1x.png](impact-0-1x.png) | 360×640 | 112493 | `592eb01023ab77df4a969ba1c84cb532d33216d7315af29ae47b47927842885a` | `da27f1f6a9808cdf4124d2cbaa9742d21547c60b` |
| [impact-0-3x.png](impact-0-3x.png) | 1080×1920 | 192379 | `fa518901c1cec65323545401c918ab96eb56dd9ca17c32faae1e8536c53b69be` | `2d7128b7483e9150b2dc9d418abbe371ae208913` |
| [impact-1-1x.png](impact-1-1x.png) | 360×640 | 112527 | `953ddf8ca14f646cad987838bba7e8e3b531fdbff236a33d2474059d5c1288ba` | `7fe4e225c1c0814f22725087c471027233b32500` |
| [impact-1-3x.png](impact-1-3x.png) | 1080×1920 | 192608 | `37b4e30532bb35b6ce5965fd7cf86bb7e0c53ff604f80e9f2ea6a231ea648aad` | `50eb8b3e8adf5849f719719df5bb2cd3906097fc` |
| [impact-2-1x.png](impact-2-1x.png) | 360×640 | 112254 | `9bdb2ea95843af430f88669d99014f1ad96717d8cedc83f08752a7d840193755` | `54ac2683ffaf5610e334a4b4c0b2707fa1238310` |
| [impact-2-3x.png](impact-2-3x.png) | 1080×1920 | 191854 | `024cdb4dfa566d9479bf8a329fa73bcd7279818f16a0c118fbd01d846bba3fd0` | `03e715d64bb3fb9e0c17f35525986daebb7ef138` |
| [impact-3-1x.png](impact-3-1x.png) | 360×640 | 112262 | `2f8cfd8517b13049cc56cd3e8e22ad7ae70133723a987fef94ea2a6605fba03d` | `eee931310a2a184f5bdac6aefdfcd2b7a2f3b488` |
| [impact-3-3x.png](impact-3-3x.png) | 1080×1920 | 191787 | `31f66ac01bdfbe24f9ef13d02c9ae0c663e297f1d5e176f64df8bea587147013` | `3a1ae64209878929ad94fca6c0854aaf961f04b8` |
| [reduced-early-1x.png](reduced-early-1x.png) | 360×640 | 112440 | `5e20e10ff531653a810e30eb2e0583b41e84789c97ba3699189130c962f5fe3f` | `fe13c72f4c6d6c9bf51b122124c8d5c053072111` |
| [reduced-early-3x.png](reduced-early-3x.png) | 1080×1920 | 192446 | `9520b75ad23df0870818c00ce17fdc9da8c8609d559ef6e0267ef37e8c63b54c` | `feaa14ec96031185e4bfa320e8a35e647f5852ea` |
| [reduced-late-1x.png](reduced-late-1x.png) | 360×640 | 112440 | `5e20e10ff531653a810e30eb2e0583b41e84789c97ba3699189130c962f5fe3f` | `fe13c72f4c6d6c9bf51b122124c8d5c053072111` |
| [reduced-late-3x.png](reduced-late-3x.png) | 1080×1920 | 192446 | `9520b75ad23df0870818c00ce17fdc9da8c8609d559ef6e0267ef37e8c63b54c` | `feaa14ec96031185e4bfa320e8a35e647f5852ea` |
| [rotor-0-1x.png](rotor-0-1x.png) | 360×640 | 112675 | `401dc268326b8e242df820664e5a6086992697cf8482d53ad6a645501329642a` | `5cceaca67ac8888ba9e14555b6093d2fb6fc58bc` |
| [rotor-0-3x.png](rotor-0-3x.png) | 1080×1920 | 191903 | `8c02a2c10ee225ed9848113f6754a96ff8564473988019a6f6953980d6aa9e39` | `3d8a1b919e58c6ce46f68d3754d3453d0f9f34c6` |
| [rotor-1-1x.png](rotor-1-1x.png) | 360×640 | 112891 | `6717ef392611b251798513f3909a5eee82ab4286bc720b02ab6eda0f8bf2d034` | `8890ed4b0ebda72ab6b06f817a37db8553059607` |
| [rotor-1-3x.png](rotor-1-3x.png) | 1080×1920 | 192084 | `3f7929695421629b490a91c5efd361a730448777c7256c9cc6df95aec6ddac87` | `6cb3b5bc50a7df1c733c6d5d114c9a4ec8efbb35` |
| [rotor-2-1x.png](rotor-2-1x.png) | 360×640 | 112819 | `33fee286b0ec1792a9590ea42269f9b8115c9b7f2e5990c78f0a598047eb15cf` | `1092272bfc09fe4cd8027c81b1e8b7c16817a94d` |
| [rotor-2-3x.png](rotor-2-3x.png) | 1080×1920 | 192066 | `92b05f382145e95c9df87581f4ee4e389991cd6cc0947ea0f4611241d8df53ad` | `9d4d9e501f3db9dda1f1aa0248fe108dcfab5b4a` |
| [shot-early-1x.png](shot-early-1x.png) | 360×640 | 112065 | `022f787ede2d19db5639ef19a9230f46ffaf3318e981317e374454243e341c31` | `d5638b1431abf7af51cb93989ea7cfda335fe6fa` |
| [shot-early-3x.png](shot-early-3x.png) | 1080×1920 | 191317 | `2a0f0a3d87f0d9a5c4ce7c9918b28969d75d5b3d9113dc9d03b49454d7f6acd4` | `0d2bd5a5e7976b3dd28050b6408207fb216fe7f4` |
| [shot-expired-1x.png](shot-expired-1x.png) | 360×640 | 112084 | `864dff90d6d217f0a6320c42db1f4f414f73b90b87607db945c9aa08879acabc` | `01d6a487334db4e37b543fe6fb0a682efd3961e0` |
| [shot-expired-3x.png](shot-expired-3x.png) | 1080×1920 | 191277 | `d3fc6769cb49112221cd718a9bc2744345224440eef4e8a7eba125fe5ae5d23f` | `12034c9a7ba41f758e4fbfe1e95fcbc40a97d774` |
| [wake-0-1x.png](wake-0-1x.png) | 360×640 | 112965 | `ed4d60dbbe5ff5641df38df1330c02437ad27c07ef20ccb9368c0840d665854f` | `998a483fceaa9f2ba24fdd9726fa7414ff531b11` |
| [wake-0-3x.png](wake-0-3x.png) | 1080×1920 | 192320 | `d8f7bf2f347c229ee2f41ec8e0c3b8137b9249aacfefcda1d8350e5dd1a98df1` | `7ef2bdf8c4c636d35bb1dc80f5521d2b8add7769` |
| [wake-1-1x.png](wake-1-1x.png) | 360×640 | 112950 | `642fc3c7776cb99cb58a66372a6f05289f45d0095195af2211ab115bfe29d8ea` | `89ce3d095419391a0f7363d74a57b0a12de2bced` |
| [wake-1-3x.png](wake-1-3x.png) | 1080×1920 | 192323 | `67d82ab6efd1813a9e3a82dc10901c3e3ec51c2f9e58cefc907dacb8b8bf6403` | `78062e15ccbed8e0c7f49fec9fa5ebad25ef7cd6` |
