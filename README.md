# game-retro-arcade-mobile

Coletânea mobile de 10 arcades originais inspirados em mecânicas clássicas. FREE: três jogos completos com publicidade somente entre partidas. PRO: compra única, dez jogos e nenhuma publicidade.

**Status:** baseline M0–M6 integrada; RIVER RΛID piloto exclusivo. R0 documentado, R1 aprovado; R2 integrado após CI aprovada; R3 integrado após CI aprovada; R4 Premium Remaster integrado; R5 interface integrada; R6 em homologação — reformulação visual profunda planejada, RV01 concluído; meta consolidada aprovada; RV02 arquivamento integrado na PR #23; catálogo RV06-A aprovado e FUEL indestrutível implementado; RV02 em desenvolvimento na PR #25, CI do candidato refinado aprovado, fidelidade visual e Android físico pendentes.

| Documento | Conteúdo |
|---|---|
| [Nomes de exibição](docs/DISPLAY-NAMES.md) | Nomes aprovados para o protótipo, IDs estáveis e gate de marca |
| [GDD geral](docs/GDD.md) | Produto, catálogo, monetização, UX, arquitetura, acessibilidade, propriedade intelectual, roadmap |
| [GDD dos dez jogos](docs/GDD-GAMES.md) | Regras, controles, física, progressão, pontuação, parâmetros, fontes históricas e 40 critérios de aceitação |
| [Resumo visual](docs/VISUAL-CONCEPTS.md) | Esboços textuais originais de menu e gameplay dos 10 jogos, paletas, HUD e inventário de assets |
| [Protocolo de revisão](docs/REVIEW-CHECKLIST.md) | Rastreabilidade, testes, evidências, severidades, gates e modelo de relatório |

## Revisão M0
[Resposta aos achados e gates](docs/REVIEW-RESPONSE.md) · [ADR-001](docs/adr/001-stack.md) · [Matriz de similaridade](docs/research/SIMILARITY.md)

## Desenvolvimento atual — RIVER RΛID

Piloto exclusivo G01, direção Premium Remaster (03). [Especificação visual](docs/RIVER-RAID-VISUAL.md) · [Planejamento](docs/RIVER-RAID-ROADMAP.md). R1 visual aprovado; R2 e R3 integrados após CI. R4 acrescentou arte modular original e áudio; R5 implementa a interface completa do piloto. Revisões independentes Copilot, aprovação visual e Android físico obrigatórias no R6. Os demais nove títulos serão reavaliados após homologação do piloto.

## Próxima etapa (marcos anteriores)
Revisão da baseline e implementação da infraestrutura compartilhada e do G03 (Prism Break) como primeiro vertical slice. Cada PR de jogo deve referenciar os IDs de requisitos e critérios de aceitação do GDD.

Nomes de trabalho sujeitos a aprovação de marca. Sem ROMs, código, mapas, gráficos, sons ou identidade de jogos proprietários incorporados. Referências históricas são apenas para pesquisa. Publicação depende de validação jurídica, marca, políticas da loja, licenças e QA.

## Reformulação visual profunda — Premium Remaster 2.0
[Plano de produção visual e retomada (RV01–RV08)](docs/RIVER-RAID-VISUAL-REFORMULATION.md). O acabamento atual não foi aprovado pelo usuário; nova direção de produção e alvo visual em escala real serão validados antes de produzir todos os assets. Homologação de áudio segue em paralelo no APK privado. Segunda revisão Copilot fica retida até nova aprovação visual.

[RV01: pesquisa, benchmarking e direção artística](docs/visual-targets/G01/RV01-ART-DIRECTION.md) concluído; próxima etapa RV02, aprovação de conceito em tamanho real.


## Current binding owner decision — 2026-12-08

The owner approved **R1-Proposta-Visual-Unica-Corrigida.png**, the single consolidated 14-panel 03 Premium Remaster concept, as the artistic quality target. This supersedes exploratory A–D / 2.5D proposals and inconsistent earlier concept details; historical approved originals remain intact. Approval is of the art target, not current runtime or release. Intended archive: `docs/visual-targets/G01/R1/R1-Proposta-Visual-Unica-Corrigida.png`; 1448×1086 PNG, 2,243,185 bytes, SHA-256 `9aa26798f31d0b6660aeed92d8b215d9611cdab618ecd753af62d4b7c0077467`, expected Git blob `d4cf269d2ddab10510820a52475efe9ee9e00431`. Archive status PR_OPEN_VERIFIED (P0 transfer resolved in PR #23; main merge/read-back pending): exact PNG committed at e773cbedfc8fb9c938677a10cbf40fc2070030b5 and independently retrieved from GitHub, decoded size 2,243,185 bytes and SHA-256 match the original. Six private temporary Library chunks (500,000 Base64 characters maximum, four read windows of at most 500 lines per chunk) were reconstructed with per-chunk and full SHA-256 verification; all six temporary entries moved to trash. Initial smaller-window read exceeded call budget; no image regeneration, compression or runtime change. Preserve prior originals. Follow [the binding decision record](docs/visual-targets/G01/ART-TARGET-DECISION.md) and resume ledger. Transfer verified in PR #23; close the main archive gate only after integration and exact-byte read-back. Independent FUEL correction and shell engineering can proceed.

- Preserve clean top-down portrait gameplay, wide blue river, thin green banks, compact yellow aircraft, small original enemies, compact consistent score/lives/FUEL/pause HUD. No artificial white dashed line on the river, visual clutter, new mechanics, perspective shift, new title or 2.5D migration. V07/V08 are the only authoritative bridge visual pair in the new board: same geometry, symmetrical narrowing, identical land roads and supports; only the over-water span destroyed, clear passage afterward. Do not add a redundant bridge concept panel. FUEL is **indestructible** per owner playtest; continuous refill even while firing, no damage/consumption/score from shots. Preserve the remaining physics, inputs, difficulty, saves and entitlement. The shared catalogue and next G01 presentation/details screen are P0; prioritize their approved menu direction (not a generic list), native layouts and real captures, before completing the other G01 art. The board is concept only, not a texture or runtime screenshot.

[HANDOFF.md](HANDOFF.md) · [ROADMAP.md](ROADMAP.md)
