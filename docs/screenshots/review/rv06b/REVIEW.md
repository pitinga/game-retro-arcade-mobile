# RV06-B — galeria de homologação visual

**Implementação e CI aprovadas; aprovação visual do proprietário pendente.**

Capturas reais do Godot 4.7.2 em Xvfb, não mockups. Todos os 66 PNGs originais estão disponíveis abaixo, sem redimensionamento dos arquivos. [Código-fonte 2eb723a](https://github.com/pitinga/game-retro-arcade-mobile/commit/2eb723adce123b989cd031224d864625e2fc63a8) · [Evidência imutável 2ef9437](https://github.com/pitinga/game-retro-arcade-mobile/tree/2ef9437be6cb0ff82a9cd67ca83541aa1b52f1b3/docs/screenshots/review/rv06b) · [Proveniência](README.md) · [SHA-256](SHA256SUMS).

| Validação | Resultado |
|---|---|
| M1–M6 / APK ARM64 | [Aprovado](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48440912005) |
| Capturas e testes de layout/foco | [66/66](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48440881685) |
| Idiomas e resoluções | PT e EN; 360×640, 360×800, 411×890 |
| Integridade | Manifesto 66 PNGs; 19 amostras verificadas independentemente, sem divergências |
| Aprovação visual | Pendente |

## 360×640 — português e inglês

### Tutorial

| Português | English |
|---|---|
| ![tutorial PT](360x640-pt-tutorial.png) | ![tutorial EN](360x640-en-tutorial.png) |

### HUD — normal

| Português | English |
|---|---|
| ![hud-normal PT](360x640-pt-hud-normal.png) | ![hud-normal EN](360x640-en-hud-normal.png) |

### HUD — combustível baixo

| Português | English |
|---|---|
| ![hud-low PT](360x640-pt-hud-low.png) | ![hud-low EN](360x640-en-hud-low.png) |

### HUD — abastecimento

| Português | English |
|---|---|
| ![hud-refuel PT](360x640-pt-hud-refuel.png) | ![hud-refuel EN](360x640-en-hud-refuel.png) |

### HUD — baixo + abastecendo

| Português | English |
|---|---|
| ![hud-low-refuel PT](360x640-pt-hud-low-refuel.png) | ![hud-low-refuel EN](360x640-en-hud-low-refuel.png) |

### Pausa

| Português | English |
|---|---|
| ![pause PT](360x640-pt-pause.png) | ![pause EN](360x640-en-pause.png) |

### Confirmar reinício

| Português | English |
|---|---|
| ![confirm-restart PT](360x640-pt-confirm-restart.png) | ![confirm-restart EN](360x640-en-confirm-restart.png) |

### Confirmar saída

| Português | English |
|---|---|
| ![confirm-exit PT](360x640-pt-confirm-exit.png) | ![confirm-exit EN](360x640-en-confirm-exit.png) |

### Fim de jogo

| Português | English |
|---|---|
| ![game-over PT](360x640-pt-game-over.png) | ![game-over EN](360x640-en-game-over.png) |

### Novo recorde

| Português | English |
|---|---|
| ![new-best PT](360x640-pt-new-best.png) | ![new-best EN](360x640-en-new-best.png) |

### Falha ao salvar

| Português | English |
|---|---|
| ![save-error PT](360x640-pt-save-error.png) | ![save-error EN](360x640-en-save-error.png) |

## Outras resoluções — arquivos originais

| Estado | 360×800 PT | 360×800 EN | 411×890 PT | 411×890 EN |
|---|---|---|---|---|
| Tutorial | [PNG](360x800-pt-tutorial.png) | [PNG](360x800-en-tutorial.png) | [PNG](411x890-pt-tutorial.png) | [PNG](411x890-en-tutorial.png) |
| HUD — normal | [PNG](360x800-pt-hud-normal.png) | [PNG](360x800-en-hud-normal.png) | [PNG](411x890-pt-hud-normal.png) | [PNG](411x890-en-hud-normal.png) |
| HUD — combustível baixo | [PNG](360x800-pt-hud-low.png) | [PNG](360x800-en-hud-low.png) | [PNG](411x890-pt-hud-low.png) | [PNG](411x890-en-hud-low.png) |
| HUD — abastecimento | [PNG](360x800-pt-hud-refuel.png) | [PNG](360x800-en-hud-refuel.png) | [PNG](411x890-pt-hud-refuel.png) | [PNG](411x890-en-hud-refuel.png) |
| HUD — baixo + abastecendo | [PNG](360x800-pt-hud-low-refuel.png) | [PNG](360x800-en-hud-low-refuel.png) | [PNG](411x890-pt-hud-low-refuel.png) | [PNG](411x890-en-hud-low-refuel.png) |
| Pausa | [PNG](360x800-pt-pause.png) | [PNG](360x800-en-pause.png) | [PNG](411x890-pt-pause.png) | [PNG](411x890-en-pause.png) |
| Confirmar reinício | [PNG](360x800-pt-confirm-restart.png) | [PNG](360x800-en-confirm-restart.png) | [PNG](411x890-pt-confirm-restart.png) | [PNG](411x890-en-confirm-restart.png) |
| Confirmar saída | [PNG](360x800-pt-confirm-exit.png) | [PNG](360x800-en-confirm-exit.png) | [PNG](411x890-pt-confirm-exit.png) | [PNG](411x890-en-confirm-exit.png) |
| Fim de jogo | [PNG](360x800-pt-game-over.png) | [PNG](360x800-en-game-over.png) | [PNG](411x890-pt-game-over.png) | [PNG](411x890-en-game-over.png) |
| Novo recorde | [PNG](360x800-pt-new-best.png) | [PNG](360x800-en-new-best.png) | [PNG](411x890-pt-new-best.png) | [PNG](411x890-en-new-best.png) |
| Falha ao salvar | [PNG](360x800-pt-save-error.png) | [PNG](360x800-en-save-error.png) | [PNG](411x890-pt-save-error.png) | [PNG](411x890-en-save-error.png) |

## Escopo

HUD de 64u, tutorial, pausa, confirmações, fim de jogo, recorde salvo e erro de persistência. Os estados de combustível/pontuação são fixtures; os resultados passam pelo host e pelo armazenamento reais. A proporção de jogo é preservada, com faixas nas telas mais altas. A validação não equivale a teste de recorte de tela, leitor de tela, toque ou desempenho em Android físico. A RV06-A permanece aprovada e inalterada. Após aprovação, arquivar os PNGs originais em docs/visual-targets/G01/RV06B e integrar após CI.
