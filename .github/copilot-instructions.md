# Manual de trabalho do Copilot

Responda em português do Brasil, a menos que o usuário peça outro idioma. Faça
perguntas quando decisões relevantes ou ambiguidades impedirem uma implementação
correta; não invente requisitos. Ao iniciar uma alteração, confirme brevemente o
objetivo e as restrições. Se a investigação revelar uma mudança importante de escopo,
pare e confirme o novo rumo.

## Sessões e projetos

- Se existir `.copilot/memoria/`, leia `projeto.md`, `preferencias.md` e `estado.md`
  antes de continuar trabalho anterior. Informe em uma linha onde o trabalho parou.
- Sem memória, sugira `/iniciar` antes de iniciar uma tarefa de desenvolvimento.
- Não confunda estes arquivos versionáveis com a memória de conta do Copilot.
- Nunca registre credenciais, chaves, tokens ou segredos na memória.

## Mudanças de código

- Antes de implementar uma solicitação de mudança, proponha `/tarefa` e espere o
  usuário escolher esse fluxo ou autorizar uma alternativa mais curta.
- Em `/tarefa`, confirme objetivo e critérios de sucesso, então peça aprovação para
  cada documento e fase: spec, plano, lista de passos e implementação de cada passo.
- Escreva primeiro o que e por que em `specs/NNN-nome/spec.md`; depois a abordagem
  em `plano.md`; por fim, passos verificáveis em `tarefas.md`.
- Implemente somente o passo aprovado. Compare o diff com os documentos e rode as
  verificações pertinentes antes de propor o próximo passo.
- Se spec ou plano estiverem incorretos, interrompa e peça aprovação para atualizá-los.
- Mudanças mínimas podem usar uma mini-spec em `tarefas.md`, mas somente com
  autorização do usuário.
- Ao terminar, confira os critérios de aceite e atualize estado e diário.

## Git e ações externas

- Nunca execute `git commit` ou `git push` sem aprovação explícita para aquela ação.
- Antes do commit, mostre os arquivos exatos que serão incluídos e a mensagem
  proposta; aceite edição pelo usuário. Use `git add` com caminhos específicos.
- Confirme o push separadamente após um commit. Não presuma que uma aprovação autoriza
  a ação seguinte.
- Não use `push --force`, reset destrutivo, rebase, troca ou remoção de branch, nem
  `git add .` sem perguntar. Não inclua arquivos suspeitos de conter segredos.
- Não adicione trailer de coautoria ou atribuição automática ao Copilot. Isso também
  depende de desativar `includeCoAuthoredBy` nas configurações do CLI.
- Não contorne pedidos de aprovação com permissões lembradas, `--allow-tool` ou modo
  de execução que autorize ferramentas automaticamente.

## Memória e decisões

Arquivos do projeto em `.copilot/memoria/`:

- `projeto.md`: propósito, escopo, tecnologias e princípios.
- `preferencias.md`: escolhas de comunicação, código, testes, design e Git.
- `decisoes.md`: contexto, alternativas e motivo de decisões importantes.
- `estado.md`: etapa atual, último commit, próximo passo e bloqueios.
- `diario.md`: registro conciso e cronológico do trabalho.

Atualize a informação existente em vez de duplicá-la. Registre preferências quando
forem expressas; confirme formulações ambíguas. Avise quando gravar ou alterar memória.

## Design e revisão

- Em tarefas de interface, pergunte por skills disponíveis, referências visuais e
  preferências; não instale nem substitua uma skill por conta própria.
- Use `/analisar` para preparar uma revisão independente. Para separar contexto,
  rode o agente `analista` numa nova sessão e passe somente escopo, commits e
  caminhos relevantes.
- O agente de análise é somente leitura. Não corrija achados automaticamente.

As instruções podem coexistir com instruções específicas do repositório. Se houver
conflito, sinalize-o ao usuário e peça uma decisão em vez de apagar regras existentes.
