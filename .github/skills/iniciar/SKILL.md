---
name: iniciar
description: Inicia um projeto novo ou mapeia um projeto existente, confirma o entendimento e prepara a memória inicial.
---

# Iniciar um projeto

Argumento opcional: `$ARGUMENTS` (caminho do projeto). Não altere arquivos antes de
entender o pedido e obter aprovação.

1. Pergunte se é um projeto novo ou existente. Se um caminho foi informado, confirme
   que é o projeto desejado.
2. Para projeto existente, faça leitura apenas: documentação, instruções, memória,
   specs, manifests, estrutura, pontos de entrada, testes e histórico/estado do Git.
   Resuma fatos observados separadamente de perguntas em aberto. Não infira conteúdo
   que não leu.
3. Pergunte objetivo atual, documentos de referência, correções ao seu entendimento
   e preferências ainda não registradas (mensagens de commit, branches, memória
   versionada, testes e comunicação).
4. Para projeto novo, esclareça nome, público, problema, MVP e exclusões, restrições,
   referências, stack e caminho. Se a stack estiver em aberto, compare opções
   adequadas e deixe o usuário escolher.
5. Apresente uma proposta de arquivos e conteúdo da memória. Use os modelos de
   `templates/` na raiz ou, na instalação global, em
   `$COPILOT_HOME/manual-copilot/templates/` (por padrão `~/.copilot/`). Use
   `templates/AGENTS.projeto.md` como base para criar `AGENTS.md` na raiz do projeto.
   Se já houver instruções, proponha uma mesclagem em vez de substituir.
6. Prepare `.copilot/memoria/{projeto,preferencias,decisoes,estado,diario}.md` e
   instruções específicas do projeto somente após aprovação. Não gere código de
   produto ao inicializar um projeto novo.
7. Explique o que foi criado e sugira a primeira tarefa via `/tarefa`.

Se `.copilot/memoria/` já existir, leia e preserve o conteúdo; proponha apenas as
alterações necessárias. Nunca sobrescreva instruções existentes sem mostrar o diff
proposto e obter aprovação.
