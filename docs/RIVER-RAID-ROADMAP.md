# RIVER RΛID — Planejamento de desenvolvimento

Data: 2026-12-07 · G01 / river-shooter · planejamento aprovado para foco exclusivo, não execução concluída.
[Especificação visual](RIVER-RAID-VISUAL.md) · [GDD](GDD-GAMES.md) · [Handoff](PROJECT_CONTEXT.md).

## Escopo
Concluir o RIVER RΛID como piloto, do conceito à homologação técnica, visual e Android. Não iniciar redesenho, correções de gameplay ou implementação de G02–G10 durante este ciclo; manter seus testes de regressão e catálogo atuais. Depois da homologação de G01, reavaliar com o usuário a seleção dos demais jogos, sem pressupor que os nove serão mantidos. O contrato FREE/PRO vigente não é alterado antes de nova decisão. Não bloquear manutenção de infraestrutura/segurança nem inferir suspensão dos outros repositórios independentes. Não publicar nem ativar vendas.

## Baseline auditada (75850b47b77bcfa4d76847b1b3b018d06260641c)
| Área | Código atual | Mudança planejada |
|---|---|---|
| Modelo | games/river-shooter/model.gd: drones/patrulhas/torretas, energia instantânea +38, faróis, setor por distância | Barcos, helicópteros, aviões, FUEL com taxa por tempo, ponte destrutível e progressão associada |
| Entrada | core/input_router.gd + app/game_view.gd: paddle horizontal e regiões fire/up/down separadas | Captura G01 de um dedo na área de jogo, delta XY e tiro mantido, exclusão do HUD |
| Layout | app/game_view.gd: G01 campo 360×464 e barra de 112u | Campo ampliado sem barra; render/input/hitboxes compartilham a transformação lógica |
| Render | app/game_view.gd:_draw_river: formas geométricas e HUD de energia | Apresentação modular com assets próprios e HUD FUEL |
| Testes | tests/test_m3.gd: células, faróis, distância, teclado | Atualizar apenas expectativas G01 deliberadamente substituídas; manter cobertura e regressão G02/G03 e demais |
| Capturas | tests/capture_m3.gd e screenshots.yml | Estados Vxx reais/fixtures rotulados, PNGs e proveniência; novos conceitos em pasta separada |
| Revisões | Copilot 47744726902: 11 relatórios, 66 PNGs, baseline antiga | Triage G01/shell aplicável e nova revisão apenas do G01 após mudança; não disparar todos os títulos a cada ciclo |

## Ciclos de execução e gates
| Ciclo | Prioridade | Entregas | Gate |
|---|---|---|---|
| R0 | P0 | Especificação, GDD revisado, handoff, roadmap, contrato de decisões; registrar a prancha de referência | Documentação consistente; identificar parâmetros abertos |
| R1 | P0 | Protótipos V03–V08/V10, estados de HUD, refuel, ponte e gestos; escolher dimensões relativas e direção artística; aprovar visual | Aprovação do usuário e verificações de leitura/folga; sem arte de terceiros |
| R2 | P0 | Prova de interação e layout: captura única, XY relativo, dedo = tiro, release/cancel, HUD isolado, aceleração/freio com teste de reabastecimento | Testes determinísticos, 30/60/120 FPS, pausa/cancel, diagonal, toque fora do campo; validar física não dependente da tela |
| R3 | P0 | Modelo clássico: novos inimigos, FUEL temporal, ponte, corredor, checkpoint, pontuação e dificuldade | Solver espaço-tempo, 1000 seeds por conjunto representativo, simulação de combustível, colisões swept, morte/reinício determinísticos; testes G01 atualizados |
| R4 | P1 | Asset pack original (tiles/sprites/animações/manifesto), render modular, HUD, efeitos e áudio; comparar com V04–V11 | Arte aprovada, contornos coerentes com hitboxes, nenhuma poluição, efeitos legíveis, performance medida |
| R5 | P1 | Card, detalhes, tutorial, pausa, confirmação, game over, recorde, PT/EN e acessibilidade; completar V01–V14 | Jornada completa, persistência/recorde conforme contrato, navegação Android e regressão shell |
| R6 | P0 release gate | Capturas reais em resoluções acordadas, validação Copilot G01, regressão completa, APK debug privado ARM64/API24+, QA Android físico e correções | Sem falhas P0/P1, revisão das imagens e gameplay pelo usuário, evidências de dispositivo, marca/licenças antes de distribuição |
| R7 | P2 | Retrospectiva, seleção de jogos restantes, extrair padrões reutilizáveis apenas após validar G01 | Decisão expressa do usuário sobre novos títulos e novo roadmap |

R0 completed (CI run 47862306832 success). R1 accepted by the owner on 2026-12-07; see visual specification §8. R2 automated validation completed and PR #16 merged; physical playtest remains pending. R3 integrated and merged after CI; R4 candidate in development/validation. R5–R7 pending. Não confundir prioridade de planejamento com severidade do Copilot. R6 é gate técnico/visual do piloto, não autorização de lançamento da coleção.

## Contratos que exigem validação em R1–R3
- Sensibilidade horizontal, velocidade alvo, dead zone vertical e resposta ao deslocamento do dedo. Proposta inicial: usar deslocamento relativo a partir do toque com velocidade limitada; voltar suavemente à velocidade normal após release, validar se mantém tempo suficiente para refuel (comparar curta desaceleração residual se necessário). Não fixar a política final sem teste/decisão.
- Tiro enquanto o dedo estiver ativo; ao soltar, cessar novos tiros, projéteis em voo continuam. Validar abordagem ao FUEL destrutível: alinhar, frear e soltar a tempo, sem necessidade de outro botão. Se inviável, ajustar taxa/posição/velocidade e apresentar alternativas antes de mudar regra aprovada.
- FUEL retangular inteiramente sobre água, taxa contínua por segundo de sobreposição, cap 100, sem recarga ao destruir; testar ganho líquido em velocidade normal e lenta, ausência de ganho fora da área, tempo em FPS distintos, último tick e simultaneidade tiro/abastecimento. Taxas/dimensões não fixadas; não reutilizar +38 instantâneo.
- Ponte obrigatória destrutível: define fim de trecho/checkpoint, passagem após destruição; testar evento único, score, colisão, ordem de impacto, sem checkpoint duplicado; política exata de hit/score e timing de respawn a definir por protótipo. Não reaproveitar faróis de escolha/boost como requisito.
- River geometry: preservar margem real, min max(0,32W, 4×largura aeronave) como ponto de partida; checar margem/ilhas/inimigos em dinâmica e espaço de reação, não apenas largura estática. Garantir FUEL alcançável considerando velocidade e consumo, ponte destrutível com antecipação suficiente.
- Balanceamento inicial: manter tripletas de dificuldade/vidas, determinismo, limites e invariantes do motor onde aplicáveis; números específicos de taxa, disparo, pontos, checkpoint e tamanho de sprites revisados com playtest. Não declarar paridade numérica com o original.
- Nome RIVER RΛID exato na interface; não alterar IDs/saves/entitlement; no release antes de validação de marca.

## Qualidade e uso de Actions
Ciclos de trabalho maiores, alterações locais agrupadas e uma validação remota principal ao fim de cada ciclo, não um commit/run por microajuste. Usar um commit lógico por repositório quando viável; executar testes locais/headless antes de CI quando ambiente permitir. Evitar disparos duplicados e revisão de todos os títulos; manter gate de CI e não desabilitar checks obrigatórios para economizar minutos. Revisão visual seletiva: ampliar workflow existente para permitir G01 + shell pertinente sem cancelar cobertura anterior; registrar source SHA e relatório privado. Sem disparar uma revisão do protótipo antigo como se fosse novo. Atualizar docs/PROJECT_CONTEXT.md ao final de cada ciclo.

Usar backlog MGS existente, não criar fila paralela; associar os ciclos às tarefas existentes do epic #10 após conferir seus critérios. Não fechar tarefas nem modificar status sem evidência. Reavaliar títulos G02–G10 após R6; toda mudança futura deve partir da especificação visual e regras aprovadas, não copiar assets de referência.

## R2 implementation checkpoint

- Logical field 360×576 after the 64u HUD; only G01 uses a single `river` touch region. Existing aspect-preserving fit/safe-area policy retained; tall displays may have letterbox. Other games and their controls unchanged.
- Router captures one pointer, ignores additional contacts, emits a capture epoch even when an OS pointer ID is reused, filters touch-emulated mouse for G01, clears capture on pause/focus loss/cancel. Gameplay reads held touch independently from discrete actions; keyboard remains available.
- Candidate gesture constants: 8u vertical dead zone; saturation after 80u beyond dead zone; speed range 0.70–1.35×; retain a 0.6s brake window after release then return smoothly to normal. These are test parameters, not final approval. Release stops new shots immediately; already fired shots continue. Horizontal steering uses existing limited-velocity relative targeting. Preserve old world tuning with BASE_H=464; H=576 controls visible field only.
- Functional HUD/plane palette only; final visual assets are R4. The older energy cells, enemy types, corridor generator, beacons and distance completion remain temporarily for regression compatibility. R2 validates brake-duration opportunity, not actual continuous FUEL refueling; overlap/destruction and real balance are R3 gates.
- Added M3 regression cases for touch capture, new epoch, hold/release, cancel, diagonal, pause, HUD, bounds, 30/60/120 fixed-step input and fit mapping. Use the existing Android workflow; no new workflow or repeated manual dispatch. Godot not available locally, CI is required before integration. Screenshots from the existing M3 capture validate rendering in CI; persistent PNG refresh at validated source SHA remains pending.
- Engineering references consulted: Godot 4.7 InputEvent and ScreenTouch documentation, GodotPrompter input-handling/responsive-ui, awesome-gamedev-agent-skills input-systems. Applied single ownership, held intent vs edge, dead zone, fixed step, aspect-safe input. No dependency or third-party source imported.


## R2 audit remediation (RR-001–RR-006)

Prior candidate CI [47889518168](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/47889518168) passed M1–M6, touch replays, 66 captures and debug ARM64 export. This does not validate the new candidate until its own CI passes.

| Finding | Candidate change / decision | Verification |
|---|---|---|
| RR-001 | Bounded touch target tracking, no overshoot; immediate lateral stop on release, including high-speed release | Moving release and 3u target regression |
| RR-002 | Compress vertical gesture range near top/bottom; min 16u travel, 8u dead zone, 0.70–1.35x | Edge speed/dead-zone tests; exact edge cannot be swiped outward, lift/reposition |
| RR-003 | Neutralize model on cancel of owner, pause/resume, resize and terminal state; retain 0.6s brake window only on ordinary release; rebase only the same capture after respawn | Lifecycle checks |
| RR-004 | Native synthetic ScreenTouch/ScreenDrag through root viewport, multitouch, cancel, focus notification and GUI pause click | Live View integration tests, not Android hardware |
| RR-005 | Evaluate fixed vs adaptive; retain aspect-preserving 360x640 competitive view for R2; adaptive camera/world extent is an R3 design dependency | Fit/letterbox hit rejection tests |
| RR-006 | Disable G01 per-frame view redraw under intro/pause/result overlays; explicitly redraw transitions/resize and resume; remove duplicate river background draw | Processing-state regression; device profiling still pending |

Layout calculation without insets: at 360x640 gameplay covers 90% height, 360x800 72%, 411x890 about 73.9%; unrestricted height with a width-scaled 64u HUD would reach about 92% on tall phones but would change obstacle anticipation if implemented by expanding the camera. Do not stretch art or silently alter simulation. R3 must explicitly compare fixed look-ahead with adaptive view and test fairness across aspect ratios. Keep R2 fixed fit until then. This is an evaluation, not implementation of full-screen adaptive gameplay.

References actually consulted: GodotPrompter using-godot-prompter, input-handling, godot-code-review, godot-testing, responsive-ui, godot-optimization; Awesome Gamedev Agent Skills router, input-systems, game-ui-ux, performance-optimization (bundled skills; upstream input/UI at 38c4a026); Awesome AI-Built Games current README: Pong Arcade (touch mobile), ClaudeSpace (top-down shooter), Asteroid Assault (arcade control/readability). Catalog descriptions only, not independently played or imported. Named intent, separate axes (deliberate for steering and speed), hold vs edge, lifecycle reset, safe-area layout and evidence-based optimization applied. Preserve current custom deterministic simulation and test harness, not replace with GUT or CharacterBody2D merely because examples use them.

R3 entry criteria: validate corrected R2 SHA and merge PR #16 first. Then split R3 into (1) corridor/bridge/road and fork geometry with both intended routes reachable; (2) rectangular temporal FUEL and release/slow traversal; (3) classic boats/helicopters/horizontal jets and swept collisions; (4) checkpoint, scoring and seeded solver/replay coverage. Begin with data/model contracts and deterministic tests, not final art. No claim of implementation until code exists and passes.


## R2 validated and merged / R3.1 work in progress — 2026-12-07

R2 PR [#16](https://github.com/pitinga/game-retro-arcade-mobile/pull/16) merged as [a4ee9c8](https://github.com/pitinga/game-retro-arcade-mobile/commit/a4ee9c8e7895d9528a45f4a25c37d4d21bd4cb86) after the exact corrected HEAD d9c901f passed [CI 47903491346](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/47903491346). Job 146922238515 logs confirmed M1–M6 zero failures, R2 gesture cases zero failures, 66 generated captures, ARM64 debug APK and identity/QA guards. The original trigger delay was not diagnosed. RR-001–004 and RR-006 automated remediation passed; RR-005 remains an adaptive-camera/fairness design dependency. No physical Android QA or final art approval implied.

R3.1 started on work/g01-r3-geometry with an isolated seeded world-geometry candidate and M3 headless tests (1000 seeds distributed over sectors 1/3/8, two lateral interval witnesses at conservative steering and maximum scroll, thin banks, contiguous land roads and symmetrical flat bridge span). The module is not yet connected to the live model/render/collision pipeline. Test execution NOT RUN locally (Godot unavailable); no new CI claimed. Geometry values are provisional, not balance approval. Next integrate model/collision/render, destruction-only span state, safe fork traversal, RR-005 camera decision and negative/real-input cases; retain R2 and legacy G01 regressions until consciously migrated. Temporal FUEL, enemy changes, checkpoint and full solver remain subsequent R3 slices. No changes to G02–G10, commercial gates or issue states.

References consulted for this cycle: GodotPrompter godot-testing and 2d-essentials; Awesome Gamedev Agent Skills procedural-gen and godot-gdscript-headless-testing; Awesome AI-Built Games current README (ClaudeSpace, top-down shooter in Phaser; Pong Arcade, touch on mobile; Quasar Saz, Godot action game). Applied data/render separation, owned RNG, deterministic seed sweep, conservative reachability and headless checks in the existing harness. Catalog descriptions only, not played or used as code/assets. No new dependency.


## R3 integrated candidate — 2026-12-07

Implemented R3.1–R3.4 in the existing fixed-step G01 pipeline: seeded river/real island, symmetric road and destructible span, time-integrated rectangular FUEL, boat/helicopter/horizontal jet, continuous projectile and enemy collision intervals, checkpoint and score ledger. Only G01 changes; final art R4. The fixed 360×640 logical view is retained deliberately for equal anticipation on tall displays (RR-005); do not stretch or expose extra hazards based on device aspect. Physical ergonomics/performance remain R6. Provisional balance: fuel 36×76, rate 48/s, drain 4/5/6/s, bridge 500 points, boat/helicopter/jet 60/100/150. Destroyed FUEL gives no score; death restores the same sector and obstacles, but reward IDs remain counted; bridge destruction is required before sector completion and fuel carries. These values require playtest, not historical parity.

Tests: preserve R2 viewport gesture cases, G02–G10 regressions, replace legacy G01 instant pickup/distance completion assertions with temporal/bridge contracts. Geometry seed checks, 3000 fuel-budget checks, 24 full live keyboard agent routes (both fork sides), swept collision and deterministic replay. Geometry and fuel budget are analytical witnesses; the live agent is representative, not proof over all input/seed combinations. Godot is not installed in the local sandbox; CI must pass on the exact candidate SHA before integration. No physical QA, no final art, no release. Three required plugins consulted: GodotPrompter 2d-essentials/godot-testing; Awesome Gamedev Agent Skills procedural-gen/godot-gdscript-headless-testing; Awesome AI-Built Games current catalog (ClaudeSpace, Pong Arcade, Quasar Saz descriptions; no copied code, assets or playtest claim).

Static review follow-up: chronological fuel integration precedes shot rewards, collision ties are fatal, FUEL/objects reserved farther from island transitions, geometry sweep expanded to 1000 seeds per sector (1/3/8), live test steering brakes using its actual acceleration. Exact candidate CI required.


## R3 merge evidence and R4 candidate — 2026-12-07

R3 completed technically: PR #18 merged at 84d0892 after CI 47909372780 passed; geometry 3000/3000, FUEL budget 3000/3000, representative actual routes 24/24, M1–M6 zero failures. Main CI 47910874556 and persistent screenshots 47910874577 both passed; source capture commit e00fa8d. Full solver is not a proof over every possible human input; balance and physical device remain separate.

R4 original pixel art: one 128×96 nearest-filter sprite atlas, 64×64 repeating water texture, modular geometry-driven shoreline/roads, sparse land-only decoration, original aircraft frames, boat, rotor frames, horizontal jets, FUEL, transient explosion and thrust. Renderer clips sprites to the unchanged 360×576 field and uses the R3 FUEL/obstacle dimensions. The aircraft has a compact visual silhouette; its decorative wing tips extend beyond the R3 collision circle. Original synthesized mono PCM audio at 16 kHz, separate bounded sound players, quiet optional ambient loop, engine pitch tracks speed, shot/impact/fuel/death/bridge/low/checkpoint feedback, existing music/effects/reduced-motion preferences honored. Pause/focus loss stops sound and redraw. No physics, RNG, control, entitlement or other game changes; the only model edits emit presentation events. HUD remains 64u, with pixel score, lives, segmented fuel and explicit low warning.

R4 candidate validation: existing M1–M6 gates preserved, new asset dimensions/bounds, PCM/loop, preference, bounded FX and event checks, five labeled actual-render fixtures (open, FUEL, paired bridge, fork/low fuel), Xvfb frame timing/draw call telemetry, 71 expected captures rather than 66. Concept images are not in the repository; written R1 requirements are authoritative. No generated concept image used as a runtime asset. No physical Android, listening/loudness, final art approval, or device battery/FPS evidence claimed. The renderer and audio are original editable source assets, not copied. Applied GodotPrompter 2d-essentials, godot-optimization and audio-system; Awesome Gamedev Agent Skills create-game-assets and audio-design; Awesome AI-Built Games game-discovery (ClaudeSpace, Quasar Saz, Pong Arcade catalog descriptions only). Final acceptance depends on exact-head CI, visual review and owner approval; physical performance and complete interface remain R6/R5 respectively.

R4 review refinement: six labeled fixtures including 411×890 advanced/jet, baseline pause captures before fixtures, paired bridge screenshot pixel invariance on both land roads and changed central span, explicit refuel HUD feedback, death clears stale world FX. 72 total captures (60 game + 12 shell). No change to acceptance gates; desktop metrics are not mobile FPS.
