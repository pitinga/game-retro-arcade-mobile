# game-retro-arcade-mobile

Coletânea mobile de 10 arcades originais inspirados em mecânicas clássicas. FREE: três jogos completos com publicidade somente entre partidas. PRO: compra única, dez jogos e nenhuma publicidade.

**Status:** baseline M0–M6 integrada; RIVER RΛID piloto exclusivo. R0 documentado, R1 aprovado; R2 integrado após CI aprovada; R3 integrado após CI aprovada; R4 Premium Remaster integrado; R5 interface integrada; R6 em homologação — reformulação visual profunda planejada, RV01 concluído, RV02 pendente.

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
