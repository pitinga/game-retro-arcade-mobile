# RV06-B — approved original native capture archive

- Owner accepted RV06-B following the HUD-only low-fuel correction. Approval scope: tutorial, HUD, pause, confirmations, results and persistence-error visuals; not physical Android, independent art scoring or release.
- Runtime source: 57cea46d7880f09c41b71fae2a267019457f9bd0; [original evidence](https://github.com/pitinga/game-retro-arcade-mobile/tree/91b22345b1da1639c8b9bc399fe2cc43b62bfec8/docs/screenshots/review/rv06b); [visual CI](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48460788750) and [M6 CI](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48460796297) passed.
- 66 native Godot 4.7.2 / Xvfb captures; 11 states × 3 sizes × PT/EN. CI verified inventory and dimensions and generated SHA-256 manifest. Exact Git blobs moved unchanged; independent full SHA-256 recomputation not performed in this iteration.
- Authorized deviations: visual-first tutorial, no central low-fuel message; red HUD indicator and existing sound. Physical Android/audio verification remains open.

[Approved cumulative gallery](REVIEW.md) · [SHA256SUMS](SHA256SUMS)

| File | Bytes | SHA-256 | Git blob |
|---|---:|---|---|
| [360x640-en-confirm-exit.png](360x640-en-confirm-exit.png) | 63289 | `da44c499aa0e12f5e96ec5a9cdca9de51a42b237c592af80fd02316f893e2dab` | `d3f7e9deffe44c96192e24dbb1fa7df74606fece` |
| [360x640-en-confirm-restart.png](360x640-en-confirm-restart.png) | 63054 | `02e8a324ed5d4da3319ce383c3ce4c2fef424ecf36fff6086175cd994f4e724e` | `290fa9f649d6073edb32e3c710738c609ae0323d` |
| [360x640-en-game-over.png](360x640-en-game-over.png) | 98028 | `cbff8182252f66ee5672b59365d68077b29c17b604afc95f0f745caa86e4446b` | `18aa4eb32ab57ba6c848519c0545048e5588c852` |
| [360x640-en-hud-low-refuel.png](360x640-en-hud-low-refuel.png) | 113157 | `fe5737828f007a2434956e16c6548702187cfd7b6215fd7d0c291436a1a4673a` | `382c4026d1b1d177261f0409f78c5225e4ac9877` |
| [360x640-en-hud-low.png](360x640-en-hud-low.png) | 113012 | `fff6e86727c4f9828f516a6d68c91236e6749b384bdd7b3f1b99eecb35aa4543` | `6d507c067cda8385d57cfeb127c10d4af92267ec` |
| [360x640-en-hud-normal.png](360x640-en-hud-normal.png) | 112261 | `49f024d39835838dc2861a24dba09fbbd358f8be82392ad6264ccca459b4bb9d` | `817fc700ee58df1589f28f294e5ff9793ff5c32d` |
| [360x640-en-hud-refuel.png](360x640-en-hud-refuel.png) | 112943 | `db6522e5ba069433fa164ca40c3544cd8825cb6f753b021f492826ac628056a6` | `b65edc74b55e9b94317671537a75029e6cc68122` |
| [360x640-en-new-best.png](360x640-en-new-best.png) | 64142 | `e65da70e04915673c6863004c23d2569f37a194415d6ab30c692b408e47b38db` | `bb29f8ea21cff821dcb520859da253b90071c79c` |
| [360x640-en-pause.png](360x640-en-pause.png) | 59251 | `a7a0ed5c1fa2e69f0f7da5019805e4a9c16e296726aae30c2b8b9c974b74b829` | `4b65908b47dc8cfabc9a29962c1a171ff19508fe` |
| [360x640-en-save-error.png](360x640-en-save-error.png) | 98911 | `eec75b686e8d696a201db902cb018c0e0f9e4462709b9745f5322d6af72227ac` | `e666dda3c1f3889382ffeca830d8ae948dc77958` |
| [360x640-en-tutorial.png](360x640-en-tutorial.png) | 53823 | `fe14ae899f6aff3991dbea3612a7941a512b4674f0ec972c5b278c9c08671090` | `73b67edc5e4e8b14bff1ac6257ad131d7b5252f7` |
| [360x640-pt-confirm-exit.png](360x640-pt-confirm-exit.png) | 66022 | `025eab8b1e60e0e8011f5e267434619f96973bcd6b0b47bd564a6abaee8b21c1` | `b1802cf61bafe3c66d50063cc520668ecb76daf9` |
| [360x640-pt-confirm-restart.png](360x640-pt-confirm-restart.png) | 64979 | `5cdb356d5d3fbbbb61fe9c97510cc88fc5aa221a81e9c666040d0a273dc99008` | `05471928c94684d50a6be4f1f992ef10ac4d56a6` |
| [360x640-pt-game-over.png](360x640-pt-game-over.png) | 101118 | `827bfb0b36f2a7d65e42fe576841d95b1657d8c3a4826e4e71bf5e74916bd978` | `4364a53cfb2761ccce69891a8006d589f8cd3f59` |
| [360x640-pt-hud-low-refuel.png](360x640-pt-hud-low-refuel.png) | 113632 | `f3f62396e9c5f64fc5ec3e03c81339786a0ee8db48ba18ef5b3bed98394d5d28` | `a504551bc1fc2b973fab0fc1a089e99fa0614213` |
| [360x640-pt-hud-low.png](360x640-pt-hud-low.png) | 113500 | `eabec797b69edb1f58f4a7701a94bff51c3beaf99b1ac4944f7e9f5ffbbf87fc` | `f6ee6d4714c803e3d4f93fcbd61b537e6a70af19` |
| [360x640-pt-hud-normal.png](360x640-pt-hud-normal.png) | 112385 | `ded2862b6e52a300a409e02d8b6446732b59ec31cfeeab4988632aa960bf751a` | `d403afd017a90db619c27c868d1cd6aa189e3150` |
| [360x640-pt-hud-refuel.png](360x640-pt-hud-refuel.png) | 113506 | `5ed80b58cfb896943f2598ec5df04699182e253af972f3e839f30a522999c016` | `274f417e20d170f0e8b7dff94863eadad3575c9b` |
| [360x640-pt-new-best.png](360x640-pt-new-best.png) | 67757 | `440e20c1e2fd22c51162242d21785e21922d0da92dd72e88147cc0ffed920262` | `bb277d7cfff9f24ee59e8f600833039a17d26979` |
| [360x640-pt-pause.png](360x640-pt-pause.png) | 60855 | `05f32d5ca975e296d2fcdc9044c4d233b2ce2e9f889092ee37346e13904bc9cf` | `bc19d7e2e3d483378ff867f21879df1d86e0734d` |
| [360x640-pt-save-error.png](360x640-pt-save-error.png) | 101739 | `d1367d9c6f51240701e2269c7d212860c2229cc71c6195a8dbe0715ee21d0c91` | `abcf79433dc485ded4a0c5718c867553c434370d` |
| [360x640-pt-tutorial.png](360x640-pt-tutorial.png) | 54831 | `bf2a2c5246d78fd921cb80e0c83b7dfeec2c8b9221738a5aaf6b24d42be3633f` | `284180c2dae1a4ca02091f6d72d0bf39646764a1` |
| [360x800-en-confirm-exit.png](360x800-en-confirm-exit.png) | 64233 | `c1585597310f441a145c45c6dabf38ac65844f6e331e8e2d938e30ebc15a37be` | `7224823200b08740da832b984bc37c5394acd9e5` |
| [360x800-en-confirm-restart.png](360x800-en-confirm-restart.png) | 63946 | `aff7e682915a62e0602f5fb2ccfa75d0016c3c5a2df2f8ac615292e0f026b02d` | `853a143ebbae8bf15c5efafb68264b8238c8ab7b` |
| [360x800-en-game-over.png](360x800-en-game-over.png) | 98837 | `21769ef3303b01f56d78f5c268370066af3b2ff8d9786013e572b51771155533` | `cae9b5ddbbe98d52c1a2f31359868278dbca446d` |
| [360x800-en-hud-low-refuel.png](360x800-en-hud-low-refuel.png) | 113934 | `801e9bcf07ace39939020fb46872ffcfb1e8955efa8e4a499d2b597e4930c015` | `d30bb82b0065320cfc4e10a5f4b25bcf0cb104fa` |
| [360x800-en-hud-low.png](360x800-en-hud-low.png) | 113775 | `0e0e18bdebd81757e13ab838920c40713ebc29e3bea76d51f0d4518234c4c75a` | `e2f4f039408595042a738a74cb87102b57e2469f` |
| [360x800-en-hud-normal.png](360x800-en-hud-normal.png) | 112987 | `76fa0d96d957622cc61d8096d6a3c2384da84c2936fa4c47eeb3f0c0f7c44ced` | `c6e68024b281b542b2f8a7231fa89c6959ad5609` |
| [360x800-en-hud-refuel.png](360x800-en-hud-refuel.png) | 113705 | `9f611a8964353ed1eb50bf68e21a589b6df844b6f2df4eef818d1d37cd5fa9e2` | `45e83b5f5d5628a7887fcb52540e52a7325f42f7` |
| [360x800-en-new-best.png](360x800-en-new-best.png) | 64149 | `6efadbb844b846b5449c4abddc1c3fd76e4691b13e4f485e4d5f8584cc7ae222` | `4aae000f010b4866f6073ee1557bc7edb9405f7f` |
| [360x800-en-pause.png](360x800-en-pause.png) | 60095 | `d3bef793942da9c380d1599246856c19250a305b2e297264b2439b1795664a59` | `24af0c6959f2a6187e5b751c5b82b2f766fa83b4` |
| [360x800-en-save-error.png](360x800-en-save-error.png) | 100033 | `0f9b9ce5869588aea86e312a16fdb9cb8d6fa71b2c0a0a014fe48fd94d480ca7` | `b6c9cde7b1297c9bb77033c3268101949d1f66bf` |
| [360x800-en-tutorial.png](360x800-en-tutorial.png) | 54618 | `03f9c76523a992167848204e2785ef29b885c677c46581c4477c3a39773a2e96` | `e4acde6dcfcf7bb109c7df9d2e07fc4b6e2a110b` |
| [360x800-pt-confirm-exit.png](360x800-pt-confirm-exit.png) | 67115 | `56c8567becedd36b5e7b3961a8ff991f3779b87589ab947203e45e769dde0485` | `318f2356d2bb0f89d7d313afd2385fc7823df53e` |
| [360x800-pt-confirm-restart.png](360x800-pt-confirm-restart.png) | 66189 | `76aab2cc997e471e6ab214bb80cd350a9b1ca7081a0dcfe4f89721c85c223622` | `e02fdaf3d6492703ba73fe2603f7487cf095dcc8` |
| [360x800-pt-game-over.png](360x800-pt-game-over.png) | 102087 | `6e087bac5daefcd11fdbd843cd7e6224a14f8dfda2b9bea11fa27213a00c5a4a` | `6a32c9f502086c2fc74e803618eeac3173831fea` |
| [360x800-pt-hud-low-refuel.png](360x800-pt-hud-low-refuel.png) | 114369 | `19f59d4334261e5e2d70c5ca89786ba5b21624eb46d5350a48eec2e8b73ae8b6` | `898ad3a31d09415454655a42867bb8121f1b824e` |
| [360x800-pt-hud-low.png](360x800-pt-hud-low.png) | 114227 | `a4f4f1b6e4eccbc24c82b4b7ecda9c5e40660cceb3662416b670d70b5c554798` | `b44ec9d53ae3e22ed92fe6333f903ee26427ebec` |
| [360x800-pt-hud-normal.png](360x800-pt-hud-normal.png) | 113004 | `0d4ad036a3a1b1b7215077f4a225e62df0c0ab71f0848ade69ad2bb81ae88bc9` | `ded1c8500ef464f24ecc511dae0052fff36eda1d` |
| [360x800-pt-hud-refuel.png](360x800-pt-hud-refuel.png) | 114243 | `c6f2fa55b46effe5cf8a4e81cf7a3105890eb4a1521606b64127a6bf0e5d21ed` | `a0cf8877731b42828097d15a723f1066c6925280` |
| [360x800-pt-new-best.png](360x800-pt-new-best.png) | 69541 | `f64eb97745a3abac4454af45e23a8e367ea3df0692e6b748fc0612d56a8c7aaa` | `52f21bb0bc79a835a50a28c43ffc302336200ba2` |
| [360x800-pt-pause.png](360x800-pt-pause.png) | 62018 | `ce4a801a069c6facd2e1967fc215ff3e0eec0e69f51912cdf6ecd6a99ba705a6` | `a1afbbd201bf72b48acf6794a175b692957c8d06` |
| [360x800-pt-save-error.png](360x800-pt-save-error.png) | 102142 | `7536aaa6f3430107174fc646a15aa039626cf530b22612cbb9e322d6b6f25b2f` | `e820bf7ad53c33238f9f65a0155d7154d9d355f4` |
| [360x800-pt-tutorial.png](360x800-pt-tutorial.png) | 56139 | `3a49eb9ff09dc3ac7ca416f7137dd85a5d75a8025545cc15c9dd25e0fa5f6340` | `82b081e2d4ce6fc46151d9d24f191496bc4346ab` |
| [411x890-en-confirm-exit.png](411x890-en-confirm-exit.png) | 75213 | `e305d93124acf6385e3fdc9f2c966b11db41763cfc80b9aee48ff79d223d32ca` | `fd907cb4d49df260bde26524ba104f7f82fa238b` |
| [411x890-en-confirm-restart.png](411x890-en-confirm-restart.png) | 74208 | `97b97cc877dc90e7f24f0c761ffe4e60e6057736c6f46115c4db9b376945f489` | `67cfc758c0024dfa5fc5378aa7ef93a84756f722` |
| [411x890-en-game-over.png](411x890-en-game-over.png) | 111417 | `f5f4efb845dbb6b636396746303f4bdf1c43472fe9e25c85c20e86405a97b48e` | `45d936c99cfdfee4e79864f15ef3da0edf77bc2b` |
| [411x890-en-hud-low-refuel.png](411x890-en-hud-low-refuel.png) | 131431 | `a152a5bd09a355004fa0a800786f00d144fbd6450bdce821b940e332c23b2ebf` | `c3181c4ee8758d6b268cd3947e5a1a4b28d6d2a6` |
| [411x890-en-hud-low.png](411x890-en-hud-low.png) | 131268 | `72680e6dc819efffee709ef595b2fab811357ab090d88ce60f4edf12b728c87c` | `ab75af7ab0b49e9d619abe26ab9901a218906fa5` |
| [411x890-en-hud-normal.png](411x890-en-hud-normal.png) | 130539 | `3dabab70b636d75d4b63655afa2b11550332f2f02ee9d2e38499e87e2a4d3cb0` | `0868ecadaab723b6e6846ca9d7fc7782b2e6358b` |
| [411x890-en-hud-refuel.png](411x890-en-hud-refuel.png) | 131224 | `a5de525b18fc6bc19a382f2d8efd6d517940fa467bc44cc615040abe1e113cb1` | `50998afb04147be63f06fea2a8f899a4382747e9` |
| [411x890-en-new-best.png](411x890-en-new-best.png) | 74375 | `e2072efc6cb2d15af7a7508aba149ec11cdb6e89d9f4836b47a66b0c22207364` | `696373326f4db72f13194f3d6f59b93714ab0c70` |
| [411x890-en-pause.png](411x890-en-pause.png) | 70102 | `cbe4a7b9eb5c4836afca5852a95666860933007fb80a8ca043d63f1342fd4caa` | `2d0106a1c1ef12d462882bbf4b1bfdcd74c845da` |
| [411x890-en-save-error.png](411x890-en-save-error.png) | 109695 | `929cf5e3e8cb89577120c3a12bf37843ffc941d30c8afe359f6e429f25f314ee` | `a775bd641703d439748ad491cf7d2aa4f0210d16` |
| [411x890-en-tutorial.png](411x890-en-tutorial.png) | 64008 | `d74c36ea21588097f863d39975396fe3ef0915f819accbd9735eccdfc6106ebd` | `00e6b65ec2029e2681f573f3b545357bd783772a` |
| [411x890-pt-confirm-exit.png](411x890-pt-confirm-exit.png) | 76893 | `d6d22e26bb30918f1fb34aa29f75e5c14f6cda74a6be1fcd7637c09155604957` | `39c1ebf56ec5c317ab2f814bca318288f956a89b` |
| [411x890-pt-confirm-restart.png](411x890-pt-confirm-restart.png) | 75111 | `32e920e3d150035a47b56bbe1628324255718bde50ad3764b6875d366d7e8a4b` | `5b8684309ecee0016c52da3d16fb1f157a6a5451` |
| [411x890-pt-game-over.png](411x890-pt-game-over.png) | 113554 | `b85708f253487b199591ee383db65fbf7964e5d242389481713576949e8a1420` | `cf797fb522c3fc90205f19845be481080ee4a20d` |
| [411x890-pt-hud-low-refuel.png](411x890-pt-hud-low-refuel.png) | 128830 | `6d330ac899672e7c7d51b375b54fa6a4b503fc8efd04e73bbab0e56a2b0adb0e` | `66602a288bbe7abb8d8714194e1d0d7f67e35b1d` |
| [411x890-pt-hud-low.png](411x890-pt-hud-low.png) | 128693 | `0ed835797a2a80ff5fc3855c476d01f52ea3c250c51e140661443de527d07f31` | `5d7f50460cf148375d62b004ead4b3872e83a5b7` |
| [411x890-pt-hud-normal.png](411x890-pt-hud-normal.png) | 127526 | `3de89b36d2ca2cca6aedeb91d97a278374477885ae5ab93cb0fdec36bf1c875f` | `072bdb9cddd9ef7eb140d52120c538176b686a3f` |
| [411x890-pt-hud-refuel.png](411x890-pt-hud-refuel.png) | 128630 | `a9a5d93bc2130d0ad90bd124c8d20800de69a2d509e5daa40b2b11765b6c5743` | `788a4ba68058693f479bebbce8d2fcf24c493eae` |
| [411x890-pt-new-best.png](411x890-pt-new-best.png) | 81282 | `e005132e4f1523cc73040068972e01482b61db3081ad15ef6ef0472d3e006e5b` | `19db0616eb4d3695a4e178a3270d07b40030efa3` |
| [411x890-pt-pause.png](411x890-pt-pause.png) | 69910 | `d01edd301987c53e4d86a4f82f1609203b020dc8af99b523512c040d6fee4fa4` | `c7421da9bee2384d55bc06d8f39313b4ce6fa281` |
| [411x890-pt-save-error.png](411x890-pt-save-error.png) | 113644 | `bd0186210cf30e0ac5e00f58d1306e9f2e0c7a4724a631934516f90440009159` | `c6fffa5edcf219c57d003d82ee7aa521981e75c6` |
| [411x890-pt-tutorial.png](411x890-pt-tutorial.png) | 63562 | `5ba3c3dc030380c28586c92c9b1f9b1ae18955249aec98ed4586b5a9f3b60913` | `c3184f3f38fadc1b85382daa9637ec8ee2b93bb8` |
