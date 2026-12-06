# Plano - Spec 001 Configuração de trabalho para GitHub Copilot

- **Status:** aprovado
- **Aprovado em:** 2026-12-05

## Abordagem

Manter a configuração portável em `.github/`, com formatos próprios do Copilot CLI:
instruções, cinco skills e um agente personalizado. Usar `templates/` como fonte
única dos modelos e instalar cópias em `$COPILOT_HOME` sem alterar as permissões ou
`settings.json` do usuário. Os instaladores farão backup apenas de arquivos de
destino diferentes.

Documentar a instalação global e por projeto, o uso de cada skill, a configuração de
coautoria/permissões, e as limitações que exigem intervenção manual. Validar scripts
e instalação em diretórios temporários. Só depois de aprovações de etapa, preparar o
repositório privado solicitado e publicar os arquivos aprovados; não incluir a
memória local.

## Alternativas avaliadas

| Opção | Vantagens | Custos/riscos | Escolhida |
|---|---|---|---|
| Instruções, skills e agente em `.github/`, com instaladores pessoais | Formatos nativos e uso por projeto/global | Revisão isolada continua manual | Sim |
| Migrar literalmente os arquivos Claude Code | Menos reescrita | Compatibilidade incompleta e licença não identificada | Não |

## Arquivos e interfaces

| Caminho | Ação e motivo |
|---|---|
| `README.md` | Documentar funcionalidades, instalação, configuração, limitações, manutenção e remoção |
| `.gitignore` | Excluir a memória local do Git |
| `.github/copilot-instructions.md` | Regras gerais de trabalho |
| `.github/skills/*/SKILL.md` | Fluxos invocáveis para iniciar, tarefa, commit, análise e memória |
| `.github/agents/analista.agent.md` | Agente de revisão sem ferramentas de escrita |
| `templates/` | Modelos de projeto, spec, plano, passos e memória |
| `install.sh`, `install.ps1` | Instalação pessoal com backup, idempotência e suporte a `COPILOT_HOME` |
| `specs/001-adaptacao-copilot/` | Documentar spec, plano e passos |
| `.copilot/memoria/` | Arquivos locais de contexto, ignorados pelo Git |

## Dados e dependências

Sem dependências de aplicação. Copilot CLI, Bash ou PowerShell, Git e `gh` autenticado
são necessários para uso, validação e publicação, respectivamente. Instaladores
escrevem apenas em `$COPILOT_HOME`/`~/.copilot`; não modificam configurações de
permissão ou coautoria.

## Riscos e mitigação

- Mudanças na descoberta de skills/agentes: usar formatos documentados pelo CLI e
  conferir os arquivos instalados com os comandos de listagem.
- Destinos com customizações: backup antes de substituir e teste de idempotência.
- Sessão do analista não isolada automaticamente: documentar nova sessão manual.
- Nome remoto existente ou falta de permissão: conferir antes de criar e não sobrescrever.
- Memória com conteúdo interno: ignorar `.copilot/memoria/` e conferir arquivos staged.

## Verificação

- Executar `bash -n install.sh`.
- Se `pwsh` estiver disponível, analisar `install.ps1` pelo parser do PowerShell.
- Testar Bash e, quando possível, PowerShell com `COPILOT_HOME` temporário: primeira
  execução instala todos os arquivos, segunda é idempotente, arquivos diferentes
  geram backup, arquivos iguais não são substituídos e caminhos customizados funcionam.
- Conferir estrutura e links internos da documentação, formatos/nomes das skills e
  agente, e ausência da memória local na lista de arquivos para publicar.
- Após a aprovação específica de publicação, confirmar que o remoto é privado e que
  o conteúdo remoto corresponde aos arquivos aprovados.
