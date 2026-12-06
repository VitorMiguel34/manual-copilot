# Spec 001 - Configuração de trabalho para GitHub Copilot

- **Status:** aprovada
- **Criada em:** 2026-12-05
- **Aprovada em:** 2026-12-05

## Objetivo

Disponibilizar uma configuração em português que adapte os principais fluxos de
trabalho do manual-claude para o GitHub Copilot CLI, com instalação global ou por
projeto e documentação suficiente para usar cada funcionalidade.

## Motivação e usuários

Pessoas que usam Copilot CLI e querem um processo explícito para iniciar projetos,
planejar mudanças com SDD, revisar memória e Git, e conduzir revisões de código.

## Requisitos

- R1. Fornecer instruções gerais para respostas em português, uso de memória,
  planejamento de tarefas, aprovação por etapa e limites de Git.
- R2. Disponibilizar fluxos invocáveis para iniciar projetos, executar uma tarefa,
  preparar commits, revisar mudanças e consultar memória.
- R3. Incluir um agente de análise somente leitura e explicar como usá-lo em sessão
  separada.
- R4. Incluir modelos de spec, plano, passos, memória e instruções de projeto.
- R5. Permitir instalação global no Copilot CLI em Bash e PowerShell, com backup de
  arquivos substituídos; documentar também instalação apenas por projeto.
- R6. Explicar instalação, uso, personalização, permissões, limitações, atualização
  e desinstalação em português.
- R7. Criar e publicar o repositório como privado em `VitorMiguel34/manual-copilot`.
- R8. Manter a memória local do repositório fora do Git.

## Fora do escopo

- Instalar ou atualizar o Copilot CLI, o VS Code ou extensões.
- Garantir automação que o CLI não oferece, como criar outra sessão de revisão sem
  intervenção do usuário.
- Executar commits ou push sem aprovação explícita.
- Redistribuir prosa-fonte do repositório de referência, que não apresentou licença.

## Critérios de aceite

- [x] CA1. Arquivos de instrução, cinco fluxos reutilizáveis e agente personalizado
  seguem os formatos documentados pelo Copilot CLI.
- [x] CA2. Os modelos cobrem documentação da tarefa e memória do projeto.
- [ ] CA3. Bash e PowerShell instalam instruções, skills, agente e modelos preservando
  backups dos arquivos diferentes que forem substituídos.
- [x] CA4. README descreve como instalar, verificar, usar, personalizar, atualizar e
  remover cada parte, incluindo limitações e passos manuais.
- [ ] CA5. Os scripts passam verificações sintáticas e testes de instalação controlados.
- [ ] CA6. O estado final publicado está no repositório privado solicitado e não
  inclui `.copilot/memoria/`.

## Casos de borda e falhas

- Destino já contém instruções, skill ou agente diferente: criar backup antes de
  atualizar.
- Arquivo de destino idêntico: não criar backup nem sobrescrever.
- `COPILOT_HOME` definido: usar a localização personalizada.
- Revisor independente: requer nova sessão iniciada pelo usuário; a skill não simula
  isolamento de contexto.
- Falha de autenticação ou nome remoto ocupado: interromper publicação e relatar o
  erro sem apagar ou substituir outro repositório.

## Referências e questões abertas

- Referência funcional: https://github.com/PedroVNeves/manual-claude
- Questões abertas: nenhuma para o escopo já confirmado; a publicação ainda depende
  das aprovações de execução de cada etapa.
