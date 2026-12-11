# game-retro-arcade-mobile

Coletânea mobile de até 10 arcades com reimplementação fiel da jogabilidade clássica e apresentação audiovisual moderna e própria. A seleção será reavaliada se não houver código/desassemblagem ou documentação técnica suficiente para validar a fidelidade. FREE: três jogos completos com publicidade somente entre partidas. PRO: compra única, dez jogos e nenhuma publicidade.

**Status:** baseline M0–M6 integrada; RIVER RΛID piloto exclusivo. R0 documentado, R1 aprovado; R2 integrado após CI aprovada; R3 integrado após CI aprovada; R4 Premium Remaster integrado; R5 interface integrada; R6 em homologação — reformulação visual profunda planejada, RV01 concluído; meta consolidada aprovada; RV02 arquivamento integrado na PR #23; catálogo RV06-A aprovado e FUEL indestrutível implementado; RV02 aprovada pelo proprietário, 12 capturas verificadas; RV02, RV03 e RV04 aprovadas e integradas; RV05 aprovada; RV06-B em validação; Android físico pendente.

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

## Referências originais — River Raid (Atari 2600, 1982)

- [Manual original em HTML](https://atariage.com/manual_html_page.php?SoftwareLabelID=409)
- [Manual em PDF — página de download](https://www.oldgames.sk/en/game/river-raid/download/4808)
- [Código Assembly desassemblado e comentado — versão imutável](https://github.com/johnidm/asm-atari-2600/blob/6ac91715a4a837987f545c6172489dd6a96849a3/riverraid.asm)
- [Arquivo Assembly bruto](https://raw.githubusercontent.com/johnidm/asm-atari-2600/6ac91715a4a837987f545c6172489dd6a96849a3/riverraid.asm)
- [Benchmark](docs/RV08-ATARI-BENCHMARK.md) · [Referências e viabilidade](docs/RV08-ATARI-REFERENCES.md)

Protótipo isolado em `prototypes/g01-classic`: campo de TV 4:3 central em paisagem 16:9, controles laterais. É uma reconstrução comportamental independente, não tradução literal de Assembly nem uso de ROM/arte original. APK de homologação privada; demais jogos e aplicativo atual preservados.

## Próxima etapa (marcos anteriores)
Revisão da baseline e implementação da infraestrutura compartilhada e do G03 (Prism Break) como primeiro vertical slice. Cada PR de jogo deve referenciar os IDs de requisitos e critérios de aceitação do GDD.

Nomes de trabalho sujeitos a aprovação de marca. Sem ROMs, código, mapas, gráficos, sons ou identidade de jogos proprietários incorporados. Referências históricas são apenas para pesquisa. Publicação depende de validação jurídica, marca, políticas da loja, licenças e QA.

## Reformulação visual profunda — Premium Remaster 2.0
[Plano de produção visual e retomada (RV01–RV08)](docs/RIVER-RAID-VISUAL-REFORMULATION.md). O acabamento atual não foi aprovado pelo usuário; nova direção de produção e alvo visual em escala real serão validados antes de produzir todos os assets. Homologação de áudio segue em paralelo no APK privado. Segunda revisão Copilot fica retida até nova aprovação visual.

[RV01: pesquisa, benchmarking e direção artística](docs/visual-targets/G01/RV01-ART-DIRECTION.md) concluído; RV02 concluída; RV03 produção das famílias de assets.


## Current binding owner decision — 2026-12-08

The owner approved **R1-Proposta-Visual-Unica-Corrigida.png**, the single consolidated 14-panel 03 Premium Remaster concept, as the artistic quality target. This supersedes exploratory A–D / 2.5D proposals and inconsistent earlier concept details; historical approved originals remain intact. Approval is of the art target, not current runtime or release. Intended archive: `docs/visual-targets/G01/R1/R1-Proposta-Visual-Unica-Corrigida.png`; 1448×1086 PNG, 2,243,185 bytes, SHA-256 `9aa26798f31d0b6660aeed92d8b215d9611cdab618ecd753af62d4b7c0077467`, expected Git blob `d4cf269d2ddab10510820a52475efe9ee9e00431`. Archive status PR_OPEN_VERIFIED (P0 transfer resolved in PR #23; main merge/read-back pending): exact PNG committed at e773cbedfc8fb9c938677a10cbf40fc2070030b5 and independently retrieved from GitHub, decoded size 2,243,185 bytes and SHA-256 match the original. Six private temporary Library chunks (500,000 Base64 characters maximum, four read windows of at most 500 lines per chunk) were reconstructed with per-chunk and full SHA-256 verification; all six temporary entries moved to trash. Initial smaller-window read exceeded call budget; no image regeneration, compression or runtime change. Preserve prior originals. Follow [the binding decision record](docs/visual-targets/G01/ART-TARGET-DECISION.md) and resume ledger. Transfer verified in PR #23; close the main archive gate only after integration and exact-byte read-back. Independent FUEL correction and shell engineering can proceed.

- Preserve clean top-down portrait gameplay, wide blue river, thin green banks, compact yellow aircraft, small original enemies, compact consistent score/lives/FUEL/pause HUD. No artificial white dashed line on the river, visual clutter, new mechanics, perspective shift, new title or 2.5D migration. V07/V08 are the only authoritative bridge visual pair in the new board: same geometry, symmetrical narrowing, identical land roads and supports; only the over-water span destroyed, clear passage afterward. Do not add a redundant bridge concept panel. FUEL is **indestructible** per owner playtest; continuous refill even while firing, no damage/consumption/score from shots. Preserve the remaining physics, inputs, difficulty, saves and entitlement. The shared catalogue and next G01 presentation/details screen are P0; prioritize their approved menu direction (not a generic list), native layouts and real captures, before completing the other G01 art. The board is concept only, not a texture or runtime screenshot.

[HANDOFF.md](HANDOFF.md) · [ROADMAP.md](ROADMAP.md)


## RV02 owner acceptance — 2026-12-09
Owner explicitly closed RV02. Approved runtime [9197464](https://github.com/pitinga/game-retro-arcade-mobile/commit/919746436aab1dd378e27bdefe0c4600ddf6711c); branch checkpoint [d6fc967](https://github.com/pitinga/game-retro-arcade-mobile/commit/d6fc967a63791d18786e5b9e77c9b49ab0daefe8) differs only in three planning documents. Exact runtime CI [48379363793](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48379363793), latest branch CI [48394725258](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48394725258), and capture CI [48379345790](https://github.com/pitinga/game-retro-arcade-mobile/actions/runs/48379345790) succeeded. All 12 actual PNGs independently retrieved from immutable [evidence 019b2a5](https://github.com/pitinga/game-retro-arcade-mobile/tree/019b2a5cacac0d799563e2aa08fb0fba0816b369/docs/screenshots/review/rv02), decoded, checked for native dimensions (360×640, 720×1280, 1080×1920) and SHA-256 recomputed against the manifest; 12/12 matched. Exact original blobs preserved in [RV02 acceptance archive](https://github.com/pitinga/game-retro-arcade-mobile/tree/feat/g01-rv02-hero-slice/docs/visual-targets/G01/RV02), separate from runtime assets; they are engine captures, not new concepts or physical Android QA. No further RV02 art iteration. Weighted visual acceptance 32.5% (RV01 10%, RV02 15%, RV06-A 7.5%). RV03 is next: original aircraft, boat, helicopter, jet, FUEL and bridge modular families, stable frame/pivot/footprint, source/provenance and native QA. Dedicated naming maintenance remains separate after RV02, preserving immutable history and stable IDs; use River Raid terminology in new work. PR #25 integration and physical Android, legal and final focused independent review remain open; no publication.
