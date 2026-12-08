# RIVER RΛID — Especificação visual v1.0

Data: 2026-12-07 · G01 / river-shooter · FREE · Android retrato.
[Regras](GDD-GAMES.md#g01--river-rλid-free-retrato) · [Plano de desenvolvimento](RIVER-RAID-ROADMAP.md) · [Nomes](DISPLAY-NAMES.md).

## 1. Direção aprovada
03 — Premium Remaster, dentro da direção Pixel Art Premium. Recuperar a experiência clássica de voo pelo rio com arte própria moderna, sem reinventar o gênero. Modernizar a definição, textura, sombras e iluminação dos elementos existentes, não a quantidade de elementos. A referência de aprovação é a coluna 03 da última prancha comparativa com árvores e pedras (07/12/2026, SHA-256 do PNG completo: 9067881677bf42fcf4da4fc739f72853ec696d3a19daddb9f630102ec7b26b36). A imagem conceitual ainda está na conversa; não é captura do jogo nem asset de runtime. Sua grafia, ponte e posto FUEL precisam seguir as regras abaixo, mesmo se a imagem apresentar desvios. Não inferir aprovação de cada detalhe da prancha.

Nome de exibição exato: RIVER RΛID (Λ U+039B); G01, slug river-shooter, saves e entitlement preservados. River Raid (Activision, 1982, Atari 2600) é referência histórica; não afirmar afiliação ou licença. Sem marcas/logotipos de terceiros, sprites, ROM, mapas, áudio ou layouts distintivos copiados. Nome de exibição provisório, sujeito ao gate jurídico.

## 2. Composição e interface
- Câmera de cima, rolagem vertical; avião amarelo voltado para cima, silhueta compacta, posição vertical estável.
- Rio azul sinuoso, margens verdes com borda inequívoca; poucas árvores e pedras, com distribuição espaçada. Nada de florestas densas, rochedos decorativos no caminho, perspectiva inclinada que confunda colisão ou efeitos excessivos. Texturas e reflexos discretos; não confundir espuma e projéteis.
- Mesma geometria, número de objetos, posições e escala relativa em comparações Classic HD / 16-bit / Premium; mudar somente acabamento. A opção 03 é a escolhida; não produzir três estilos no runtime.
- Barcos, helicópteros, jatos, FUEL retangular e pontes transversais com silhuetas originais, claramente distinguíveis por forma e não apenas cor. FUEL totalmente no rio, estreito, alongado no sentido do voo, sem ocupar toda a passagem. Ponte bloqueia até ser destruída; destroços decorativos não devem enganar sobre passagem.
- HUD superior compacto: pontuação, vidas (ícones de avião), combustível e pausa. Reservar área de toque de pausa conforme GDD geral; sem título gigante, barra inferior de comandos, joystick, botão de tiro ou botões de velocidade. Campo jogável utiliza o restante da área segura.
- Tipografia pixel legível no placar/títulos; textos pequenos em sans. Combustível com preenchimento e indicador de baixo nível com texto/ícone além da cor. Interface PT-BR/EN. Sem bloom, scanlines obrigatórias ou tremor intenso; respeitar redução de movimento.
- Paleta inicial (não aprovada como valores finais): água #0758A6/#168ED0, reflexos #53BCE7, vegetação #79B522/#356A24, margem #C79A60, aeronave #FFD126, perigo #D73A32, HUD #101A2B, texto #F4F5ED. Validar contraste nas capturas e dispositivo.
- Layout lógico inicial 360x640, HUD 64u, campo candidato 360x576u (sem faixa inferior). Responsividade: 360x640, 360x800, 411x890 e safe areas reais; preservar proporção e física. Política de expansão/letterbox depende de teste; não esticar sprites nem criar vantagens de visibilidade.

## 3. Interação
Um dedo na área jogável = disparo contínuo; dedo retirado = para de emitir novos tiros. Arrasto relativo horizontal desloca lateralmente sem teleporte; para cima acelera a rolagem; para baixo freia; diagonal combina. A aeronave não precisa mudar de posição vertical. HUD/menus não iniciam tiros; cancelamento, pausa, perda de foco e toque extra não podem deixar disparo preso. Decisões de sensibilidade, dead zone, retorno à velocidade normal e transição para abastecimento dependem de protótipo e playtest. Teclado QA permanece.

## 4. FUEL e cenário
Recarregar continuamente enquanto houver sobreposição real com o retângulo do FUEL, saturando no máximo. Mais tempo de passagem = mais recarga; desacelerar favorece abastecimento, desde que o consumo não anule o ganho. Sem coletável de energia instantâneo; sem pousar, sair do rio ou encostar na margem. FUEL pode ser destruído por tiro; validar a estratégia de alinhar, frear, soltar dedo e atravessar. A arte deve corresponder à área interativa e deixar folga lateral. Largura inicial candidata ~10–15% da tela; não valor de balanceamento aprovado. Corredor inicial conserva a regra max(0,32W, 4×largura da aeronave); validar passagens em torno de obstáculos/ilhas e ponte destruída.

## 5. Protótipos visuais antes da programação
Todos os protótipos devem mostrar o mesmo modelo de aeronave e linguagem gráfica. Nenhum screenshot de conceito é evidência de implementação.

| ID | Tela-alvo | Critério |
|---|---|---|
| V01 | Card no catálogo | Nome exato, arte própria, FREE |
| V02 | Detalhes | Dificuldade, recorde, jogar, regras concisas |
| V03 | Tutorial | Um dedo: movimento, velocidade, tiro, soltar para abastecer |
| V04 | Rio aberto | HUD compacto, margens, poucos objetos |
| V05 | Curvas/estreitamento | Bordas legíveis, folga navegável |
| V06 | Abastecimento | FUEL retangular estreito no rio, sobreposição e indicador |
| V07 | Aproximação de ponte | Obstáculo inequívoco, aviso suficiente |
| V08 | Destruição de ponte | Abertura navegável, efeito curto |
| V09 | Bifurcação | Ilha e rota segura, sem confundir decoração com hitbox |
| V10 | Combustível crítico | Medidor baixo, ícone/texto e feedback |
| V11 | Dificuldade avançada | Mais desafio por ritmo/posicionamento, não poluição |
| V12 | Pausa | Continuar, reiniciar e catálogo; confirmação de abandono |
| V13 | Fim de jogo | Pontuação, recorde, motivo, repetir, catálogo |
| V14 | Novo recorde | Destaque discreto, sem moeda/recompensas novas |

Produzir primeiro V04–V08 e V03/V10 para testar composição e gesto. Completar os demais antes da homologação. Aprovar screenshots de conceito, gerar assets separados e depois comparar capturas reais. Guardar futuros protótipos aprovados em docs/visual-targets/G01/ (com manifesto), separados de docs/screenshots/ (capturas reais). Imagens de terceiros somente como links de pesquisa. Não publicar o conceito como screenshot real.

## 6. Assets e critérios
Aeronave (neutro/inclinação), três tipos de inimigo, FUEL, ponte íntegra/destruída, água/margem/ilha em tiles, árvores/pedras discretas, rotores/esteiras/propulsão, projétil/impacto/explosão, HUD, pausa, card e telas de resultado. Sprites/tiles modulares, animação e colisão separadas; não usar uma imagem do jogo como cenário gigante. Manifesto por asset: origem, ferramenta, descrição, licença/autorização comercial, hash, autor, data, modificações e revisão de similaridade. Testes de legibilidade, contraste, escala, hitboxes, FPS e bateria; Android físico separado. Áudio original, não copiar gravações do clássico.

## 7. Referências e uso
- [Game UI Database](https://www.gameuidatabase.com/) e [Interface In Game](https://interfaceingame.com/): HUD, menus, indicadores, estados; Nuclear Throne como exemplo de legibilidade pixel art.
- Patterna (Figma): padrões mobile, organização de componentes; verificar acesso/listagem antes de citar padrões específicos.
- [AppShot Gallery](https://www.appshot.gallery/): clareza de apresentação mobile; Dragon POW! como referência de comunicação visual.
- [Awesome AI Built Games](https://github.com/lappemic/awesome-ai-built-games): descoberta de processos e projetos, não copiar arte ou código sem verificar licença.
- [GodotPrompter](https://github.com/jame581/GodotPrompter) e [Awesome Gamedev Agent Skills](https://github.com/gamedev-skills/awesome-gamedev-agent-skills): ler skills individuais de Godot/GDScript, 2D, input, UI, geração procedural, testes e export; selecionar só as pertinentes, verificar licença e conteúdo antes de adoção. Não executar scripts de terceiros automaticamente.
- [Manual histórico](https://atariage.com/manual_html_page.php?SoftwareLabelID=409), [perfil histórico](https://atariage.com/software_page.php?SoftwareLabelID=410): regras gerais, combustível, ponte e leitura visual. Atari Recharged e Sky Force Reloaded são referências complementares de acabamento, não de novas mecânicas.
- Limitação registrada: pesquisa anterior não teve acesso integral à Game UI Database e à galeria interna do Patterna. Documentar exemplos acessíveis, link, tela, decisão e restrições em futuras pesquisas; não alegar inspeção de material inacessível.

## 8. R1 acceptance — 2026-12-07

The owner explicitly closed R1 after the V01–V14 concept discussion and approved the paired bridge principle. The full concept and approved bridge images remain conversation references, not runtime assets. Final board SHA-256: 9fe0e06b75c7d2136792b2439cf4e7bb50c4f6ff468b9708180332927819e0bb. Approved V07 reference SHA-256: a0c398323f518b6d217c6c66574c802ed1b063ed480712d2a6f7861727999e73; V08: 85100c18e5c10bf3101119352739725c5e842061df23332f15001ae53b975ad2. The images may contain presentation differences (e.g. layout, trademark symbols or title lettering); the explicit requirements below take precedence over these accidental details. No asset files were copied to the repository.

- Open river: very thin green banks on both sides, enough to establish the river; avoid taking valuable horizontal maneuvering space on 9:16. Sparse trees and rocks, not empty terrain or clutter.
- V07/V08: same bank shape, narrow progressively and symmetrically toward the transverse road at its bridge span, widen again beyond it. The road continues on land on both sides. Only the span is destroyed; the remaining road/banks do not change. Clear central opening after a brief effect, no misleading debris collisions. Player approaches from below. Keep sufficient effective passage width and reaction time.
- V09: size the island so both intended routes are genuinely traversable with clearance and approach/rejoin time; never draw a false playable branch. Validate against the R3 solver and physical input.
- Include an enemy aircraft moving horizontally across the river; render silhouette/orientation aligned to horizontal motion. Do not omit it in the asset inventory.
- Keep the approved display name RIVER RΛID, no third-party marks or decorative legal symbols. The exact art, sizes and numerical balance remain subject to R4 and gameplay testing.

## Owner decision — review disposition (2026-12-07)
Keep the deliberately selected RIVER RΛID name (U+039B). The visual resemblance to A is intentional, not a defect. HUD uses coherent PT-BR (PONTOS, VIDAS, COMB.) and EN (SCORE, LIVES, FUEL); world FUEL station lettering is intentional in both locales. Preserve the fixed 360×640 competitive viewport and original sparse art direction. Legal clearance is separate.


**Active visual production plan (2026-12-07):** [Deep Visual Reformulation — Premium Remaster 2.0](RIVER-RAID-VISUAL-REFORMULATION.md). Owner rejected the current R6 art as insufficient for commercial quality. This plan is the authoritative R6 visual work breakdown and resume ledger (RV01–RV08), not a replacement of the approved gameplay or a parallel roadmap. Current visual reformulation: RV01 pending, 0/8 accepted. Hold the second Copilot review until the deeper visual iteration is presented and accepted. R6 remains open; physical audio QA proceeds independently.
The approved R1 direction and V01–V14 remain mandatory; the R6 owner rejection concerns production quality, not the intentional name, mechanics or sparse composition. RV02 establishes a new actual-size approved production target before mass asset production. Source scale, palette and budgets are proposals until validated.


**RV01 completed (2026-12-07):** [catalog-first research and art-direction bible](visual-targets/G01/RV01-ART-DIRECTION.md). Awesome AI-Built Games primary source, five primary visual comparisons, original production brief, source inventory and actual desktop CI baseline. RV02 next; 10% weighted roadmap, one of eight stages complete. Physical baseline/owner target/second Copilot remain pending; no runtime changed or art approval implied. This supersedes the earlier RV01-pending checkpoint.


## R1 archive recovery checkpoint — 2026-12-07 (resolved)
All four historical R1 original PNGs recovered from the user's Library, uploaded byte-for-byte to GitHub, and independently read back with matching SHA-256 and Git blob hashes. [Archive manifest](visual-targets/G01/R1/README.md), [immutable archive commit](https://github.com/pitinga/game-retro-arcade-mobile/commit/49a2f7b2b1d7805e1f2d7d8332fb97f5041dca76). The P0 archive blocker is resolved. The verified transfer procedure uses local Base64 chunks (each <=800,000 ASCII bytes), a private authorized ChatGPT Page's temporary file references and text-source reads, then the existing authenticated GitHub create_blob/create_tree/create_commit and explicit Base64 fetch_file readback. No new GitHub/OpenAI API credentials, external storage service, regeneration, recompression, runtime changes or publication. See [ADR 002](adr/002-visual-archive-transfer.md). Before further RV02 visual exploration or production read these actual originals and use the approved 03 composition as the required baseline, not newly generated A–D images. Historical R1 approval remains unchanged. Newer owner decisions remain separate P0 work: catalog and next details screen redesign, and FUEL must be indestructible (pending implementation), replacing historical destructibility instructions. Do not modify archival images to reflect changed gameplay. RV01 remains complete and RV02 pending; physical device/owner and second review gates remain open.
