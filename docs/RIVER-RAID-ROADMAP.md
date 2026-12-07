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

R0 completed (CI run 47862306832 success). R1 accepted by the owner on 2026-12-07; see visual specification §8. R2 candidate implementation started in this branch; CI and physical playtest remain pending. R3–R7 pending. Não confundir prioridade de planejamento com severidade do Copilot. R6 é gate técnico/visual do piloto, não autorização de lançamento da coleção.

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
