# Passos - Spec 001 Configuração de trabalho para GitHub Copilot

Cada etapa será concluída, verificada e apresentada separadamente. Nenhum commit ou
push será executado sem aprovação específica.

- **Branch:** `feat/manual-copilot` (a criar após aprovação desta lista)

| # | Passo | Verificação | Commit sugerido | Feito |
|---|---|---|---|---|
| 1 | Revisar e finalizar instruções, skills e agente para os fluxos Copilot | Conferir formato/frontmatter, conteúdo, nomes e referências aos caminhos de memória | `feat(copilot): adicionar fluxos de trabalho` | [x] |
| 2 | Criar modelos e instaladores globais Bash/PowerShell com backups | Sintaxe e testes controlados de instalação, repetição, backup e `COPILOT_HOME` | `feat(install): adicionar instaladores e modelos` | [x] |
| 3 | Finalizar documentação e registro de spec, plano e passos | Conferir cobertura por funcionalidade, links, comandos, limites e arquivos versionáveis | `docs: documentar uso do manual-copilot` | [x] |

## Notas

- Validar os scripts antes da etapa de publicação; corrigir qualquer falha no passo
  correspondente, com nova verificação e aprovação.
- Cada commit requer autorização própria. A criação do remoto privado foi solicitada
  e confirmada; não sobrescrever um remoto preexistente.
- Push requer autorização explícita separada. Não publicar `.copilot/memoria/`.
