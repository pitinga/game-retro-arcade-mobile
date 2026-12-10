# RV06-B — auditoria de fidelidade artística

## Referência original aprovada — R1

![R1 original](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/visual-targets/G01/R1/R1-Proposta-Visual-Unica-Corrigida.png)

[Decisão artística vinculante](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/visual-targets/G01/ART-TARGET-DECISION.md) · [Review cumulativo auditado](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/review/rv06b/REVIEW.md) · Fonte RV06-B 2eb723adce123b989cd031224d864625e2fc63a8.

**Parecer do revisor: não recomendar aprovação visual ainda.** A CI verifica função, layout, foco, persistência e exportação; não certifica fidelidade artística. Esta avaliação não é decisão de aprovação/rejeição do proprietário.

| Painel | Alvo aprovado | Evidência atual | Correção obrigatória proposta |
|---|---|---|---|
| V03 tutorial | Avião central, quatro setas, ícone de toque/disparo, título amarelo | [tutorial](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/review/rv06b/360x640-pt-tutorial.png): pequena prévia e lista de cinco textos | Diagrama nativo em torno do avião original, setas claras e ícone de toque; instruções PT/EN corretas e curtas, manter regra FUEL |
| V12 pausa | PAUSA amarela; botões azuis com volume, borda clara e ícones | [pause](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/review/rv06b/360x640-pt-pause.png): painel plano, continuar amarelo, demais azul-acinzentado, sem pictogramas | Título arcade, azul em camadas com contorno, ícones continuar/reiniciar/sair, manter ações e foco; não acrescentar opções sem autorização |
| V13 fim de jogo | Explosão radial laranja/vermelha, avião em silhueta, GAME OVER em tipografia arcade, score amarelo dominante; replay verde | [game-over](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/review/rv06b/360x640-pt-game-over.png): modal convencional, título branco e pontuação em texto | Arte original de explosão/silhueta estática ou movimento reduzido, título e score grandes, replay verde, catálogo azul, causa/setor/recorde secundários |
| V14 recorde | Estrela dourada, louros, título de celebração, score grande, replay verde | [new-best](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/review/rv06b/360x640-pt-new-best.png): apenas borda e texto dourados | Emblema original estrela/louros, composição celebratória, score dominante, replay verde, catálogo azul; apenas quando efetivamente salvo |
| V10 combustível crítico | Aviso vermelho explícito com pictograma FUEL e texto legível | [hud-low](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/review/rv06b/360x640-pt-hud-low.png): pequeno ! BAIXO no HUD | Aviso vermelho compacto, sem ocultar rota ou piscar, rótulo e ícone; manter porcentagem e estado combinado acessível |
| V04–V11 HUD | Score amarelo, vidas em avião, barra segmentada e pausa compacta | [hud-normal](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/review/rv06b/360x640-pt-hud-normal.png): elementos equivalentes mas acabamento de caixas finas | Melhorar materiais, contornos, tipografia e legibilidade sem ampliar a área de 64u |
| Confirmações e erro de gravação | Extensões funcionais não ilustradas na R1 | [confirm-restart](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/review/rv06b/360x640-pt-confirm-restart.png), [confirm-exit](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/review/rv06b/360x640-pt-confirm-exit.png), [save-error](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/review/rv06b/360x640-pt-save-error.png) | Aplicar mesma gramática arcade, manter cancelamento prioritário e mensagem de falha real |

## Catálogo e apresentação (RV06-A — aprovação anterior preservada)

![Referência catálogo](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/visual-targets/shell/RV06-A/catalog-approved.png)

[Captura histórica do catálogo](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/360x640-catalog.png) tem composição 2 colunas e cabeçalho retro compatíveis, mas difere na arte dos cards (paisagens detalhadas em lugar de sprites pixel-art simples), profundidade, tipografia e acabamento. Não é prova de nova regressão no código atual: [SOURCES.md](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/SOURCES.md) aponta fonte anterior 5f660231. [Captura histórica de detalhes](https://github.com/pitinga/game-retro-arcade-mobile/blob/b9fbffe5718ae01ee9cd8e09b11f58aba13a9fe3/docs/screenshots/G01-360x640-pt-fixture-details.png) mostra dificuldade e instrução de abastecer sem atirar obsoletas. A fonte atual de app/main.gd direciona G01 acessível diretamente à partida; não reintroduzir tela ou fluxo de V02 automaticamente. Recapturar shell e G01 no SHA final da RV08; qualquer reabertura de RV06-A depende do proprietário.

## Critérios de correção

**Decisão do proprietário (2026-12-09): fidelidade artística obrigatória de 5/5 em cada painel aplicável**, sem compensar divergências por média. Comparar capturas reais lado a lado com R1; corrigir composição, proporções, paleta, tipografia, iconografia, materiais e hierarquia até não restarem desvios relevantes não autorizados. CI não comprova fidelidade artística; aprovação final permanece com o proprietário.

- Reusar a referência aprovada como alvo obrigatório, não como textura pronta. Criar ícones, ornamentos, bordas, emblemas e ilustrações originais modulares; texto continua nativo, localizável e acessível.
- Gramática arcade: títulos fortes e contornados, fundo azul-marinho, molduras com profundidade, botão azul para navegação, verde para jogar/rejogar, amarelo para score e celebração, vermelho para alerta/derrota. Sem excesso de efeitos ou flashes; manter contraste e foco visível.
- Não mudar regras, telas/ações já aprovadas, armazenamento, entitlement, FUEL, controles ou catálogo sem autorização. Preservar cancelamento prioritário, score integral, 64u HUD e alvos 52u/48u.
- Manter cobertura de todos os 66 estados (11 × 3 formatos × 2 idiomas), ampliar casos se necessário, verificar CI, legibilidade, foco, contraste e fidelidade comparativa com V03/V10/V12–V14. Exibir review cumulativo com R1 primeiro; preservar histórico separado.
- Avaliação qualitativa: UI/tipografia e fidelidade 2/5 (abaixo da meta anterior de 4/5, substituída pela exigência de 5/5 em 2026-12-09); legibilidade das amostras inspecionadas 4/5. Não pontuar outras dimensões sem auditoria própria. Não é teste físico de acessibilidade nem revisão independente Copilot.

## Métodos e referências

Make a Game: completude dos estados de interface (sem gerar link ou transferir projeto); Awesome Gamedev Agent Skills: game-ui-ux e create-game-assets, consistência de linguagem, escala e acessibilidade; [Awesome AI-Built Games](https://github.com/lappemic/awesome-ai-built-games): catálogo consultado, Oyster Arcade (identidade retro coerente) e Pong Arcade (controles móveis) apenas referências descritivas, não jogados nem reutilizados. O R1 aprovado é a autoridade, não exemplos externos.

**Status:** recomendação de correção antes da aprovação; 77.5% aprovados, RV06-B pendente. Nenhuma alteração de runtime, novos assets ou nova aprovação neste documento.