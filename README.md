# manual-copilot

Configuração em português para orientar o GitHub Copilot CLI no trabalho com
projetos. Ela adapta os fluxos do [manual-claude](https://github.com/PedroVNeves/manual-claude)
para os recursos do Copilot: instruções, skills invocáveis como comandos e agentes
personalizados. Os arquivos e a documentação daqui foram escritos para esta
implementação; não são uma cópia dos textos do projeto de origem.

## O que está incluído

| Recurso | Como usar |
|---|---|
| Instruções gerais | Carregadas automaticamente em todas as sessões após a instalação |
| `/iniciar` | Levantamento guiado de um projeto novo ou existente |
| `/tarefa <descrição>` | Desenvolvimento orientado por spec, plano e passos aprovados |
| `/commit` | Revisão das mudanças e proposta de commit antes de executá-lo |
| `/analisar [escopo]` | Prepara uma revisão independente com o agente `analista` |
| `/memoria [arquivo]` | Consulta e atualiza a memória do projeto |
| Agente `analista` | Revisor sem ferramentas Copilot de edição de arquivos |
| Modelos | Specs, planos, tarefas, memória e instruções iniciais do projeto |

O foco é o **Copilot CLI**. Os arquivos dentro de `.github/` também podem ser
copiados para um repositório e fornecem as instruções, skills e agente em escopo
daquele projeto. Recursos e caminhos variam entre produtos Copilot; este instalador
não altera configurações do VS Code.

## Requisitos

- Git e GitHub Copilot CLI instalados e autenticados.
- Shell compatível: Bash (macOS, Linux ou Git Bash) ou PowerShell 5.1 ou posterior.
- Os instaladores não requerem Python, `jq` ou dependências adicionais.

Confira os comandos de instalação e atualização do Copilot CLI na
[documentação oficial do GitHub](https://docs.github.com/en/copilot). Para detalhes
sobre instruções de repositório, consulte o guia oficial de
[instruções personalizadas](https://docs.github.com/copilot/how-tos/configure-custom-instructions/add-repository-instructions).
Para começar a usar o CLI, consulte o
[guia rápido oficial](https://docs.github.com/en/copilot/get-started/cli-quickstart).
Este repositório não instala nem atualiza o CLI.

## Instalação global

As instruções, skills e o agente passam a valer nos projetos abertos pelo Copilot CLI.
O instalador preserva seus arquivos globais preexistentes; se algum arquivo de
destino tiver conteúdo diferente, ele é guardado em uma pasta de backup antes da
substituição. Arquivos idênticos não são regravados, e o instalador não remove
skills ou agentes antigos que não estejam mais nesta versão.

**macOS / Linux / Git Bash**

```bash
git clone https://github.com/VitorMiguel34/manual-copilot.git
cd manual-copilot
./install.sh
```

**PowerShell**

```powershell
git clone https://github.com/VitorMiguel34/manual-copilot.git
Set-Location manual-copilot
.\install.ps1
```

Depois, abra uma nova sessão do Copilot CLI. Use `/skills` para verificar se as
cinco skills aparecem; `copilot instruction list` lista as fontes de instruções.

Para atualizar a configuração, atualize o clone e execute o instalador novamente.
Os backups ficam em
`~/.copilot/manual-copilot-backups/<data-hora-processo>/` (ou sob `$COPILOT_HOME`,
se essa variável estiver configurada). Para usar uma pasta personalizada, defina
`COPILOT_HOME` antes de executar o instalador.

## Instalação somente em um projeto

Copie o diretório `.github/` e `templates/` deste repositório para a raiz do projeto.
Não copie o instalador. Acrescente a regra `.copilot/memoria/` ao `.gitignore` do
projeto (sem substituir outras regras) ou decida conscientemente versionar a memória.
Reinicie o Copilot CLI dentro do projeto e confira as instruções com
`copilot instruction list` e as skills com `/skills`.

Essa opção compartilha a configuração com quem obtiver os arquivos versionados no
projeto. Antes de versionar a memória, avalie se ela contém informações internas.
Nunca salve senhas, tokens, chaves ou outros segredos nela.

## Configuração adicional do Copilot CLI

O manual pede aprovação antes de cada commit e push. Mantenha o modo de permissão do
Copilot CLI em modo interativo e não autorize permanentemente `git commit` ou
`git push`. Não use `--allow-tool` para esses comandos. As instruções do modelo não
substituem as permissões efetivas do CLI.

Para desativar a atribuição automática de coautoria do Copilot em commits:

```text
/settings includeCoAuthoredBy off
```

Isso altera a configuração do Copilot CLI, não os metadados já existentes do Git.
O instalador não modifica `settings.json` nem as permissões do usuário.

## Como usar cada funcionalidade

Os nomes das skills também são comandos slash. Exemplos:

```text
/iniciar .
/tarefa adicionar validação ao formulário de cadastro
/commit
/analisar semana
/memoria preferencias
```

### Início de projeto — `/iniciar [caminho]`

Escolha projeto existente ou novo. Para um projeto existente, confirme o caminho,
peça a leitura dos arquivos relevantes e valide o entendimento antes de criar a
memória. Para um projeto novo, esclareça objetivo, MVP, restrições, stack e local.
No fim, apresente os arquivos que pretende criar e espere aprovação.

`/init` é um comando nativo do Copilot CLI; esta configuração não o substitui nem
intercepta. Para iniciar um projeto pelo fluxo guiado, rode `/iniciar` antes de
`/init`. Se já houver instruções no projeto, revise-as antes de alterar.

### Desenvolvimento estruturado — `/tarefa <descrição>`

Uma tarefa percorre seis fases, com confirmação nos portões: entender e confirmar o
pedido; escrever `spec.md` (o que e por quê); preparar `plano.md` (como e riscos);
quebrar o trabalho em passos pequenos; implementar e verificar um passo por vez; e
conferir os critérios de aceite e atualizar a memória. Os documentos ficam em
`specs/NNN-nome/`. Cada passo propõe um commit próprio, que só ocorre após aprovação.

O manual recomenda esse fluxo para mudanças de código. Perguntas e investigações sem
alteração não precisam virar tarefa. Para uma mudança muito pequena, pergunte se o
usuário quer o fluxo completo ou uma mini-spec registrada em `tarefas.md`.

### Commits — `/commit`

O comando revisa `git status`, diffs staged e unstaged, identifica arquivos que
precisam de cuidado e apresenta os caminhos e a mensagem proposta. Aguarda aprovação
explícita antes de adicionar arquivos específicos e executar `git commit`. A
aprovação de um commit não autoriza outros commits nem um push. Depois do commit,
pergunta separadamente se deve fazer push.

### Revisão — `/analisar [escopo]`

Sem argumento, propõe como escopo os commits do dia e mudanças não commitadas. Também
aceita uma pasta, intervalo de commits ou período claro. A skill prepara um prompt
enxuto com caminhos e escopo; para separar o contexto da conversa principal, abra
outra sessão do Copilot CLI com `copilot --agent analista` na raiz do projeto e
forneça somente esse prompt. O agente não recebe as ferramentas Copilot de edição,
mas tem acesso a shell para diff e verificações. A instrução de somente leitura não
é um limite de segurança: mantenha as confirmações de comandos do CLI ativas e não
autorize comandos que alterem o repositório.

Depois, peça o resultado, salve o relatório em `.copilot/analises/AAAA-MM-DD.md` e
mostre os achados por gravidade. Não corrija nada sem o usuário escolher os achados.
O CLI não é iniciado em uma sessão separada automaticamente pela skill; a separação
é um passo manual descrito acima.

### Memória — `/memoria [arquivo]`

A memória de cada projeto vive em `.copilot/memoria/`: visão do projeto,
preferências, decisões, estado e diário. Sem argumento, mostre um resumo; com nome,
mostre o arquivo correspondente. Só atualize quando solicitado ou quando o usuário
aprovar o registro. Não duplique entradas nem grave segredos. A memória é composta
por arquivos do projeto e não é a mesma coisa que o recurso de memória da conta
Copilot.

### Design

Quando a tarefa envolver interface ou identidade visual, pergunte se o usuário quer
usar alguma skill de design já disponível, trabalhar sem skill ou fornecer
referências. Confira skills disponíveis com `/skills`; não afirme que uma skill
externa está instalada sem verificar. Registre preferências aprovadas em
`.copilot/memoria/preferencias.md`.

## Arquivos e personalização

- `.github/copilot-instructions.md`: regras gerais; personalize idioma, limites e
  convenções globais.
- `.github/skills/*/SKILL.md`: um fluxo por skill/comando; adapte suas etapas sem
  enfraquecer os portões de aprovação.
- `.github/agents/analista.agent.md`: escopo e limites do revisor.
- `templates/`: modelos de documentos gerados pelos fluxos.
- `.copilot/memoria/` e `.copilot/analises/`: dados criados dentro de cada projeto;
  os modelos não contêm os dados reais.

Na instalação global, os modelos ficam em
`~/.copilot/manual-copilot/templates/` (ou `$COPILOT_HOME/manual-copilot/templates/`).
Em uma instalação por projeto, ficam em `templates/` na raiz.
Ao iniciar um projeto, use `templates/AGENTS.projeto.md` como base de um `AGENTS.md`
na raiz do projeto. Se já existir um `AGENTS.md`, revise e mescle as regras em vez
de substituí-lo.

## Desinstalação

Remova, após conferir se não contêm personalizações que deseja guardar. Se
`COPILOT_HOME` não estiver definido, use `~/.copilot`:

- `copilot-instructions.md` de `$COPILOT_HOME/`;
- as pastas `iniciar`, `tarefa`, `commit`, `analisar` e `memoria` de
  `$COPILOT_HOME/skills/`;
- `analista.agent.md` de `$COPILOT_HOME/agents/`;
- `$COPILOT_HOME/manual-copilot/`.

Se um arquivo foi substituído durante uma atualização, os backups estão em
`$COPILOT_HOME/manual-copilot-backups/`. A instalação por projeto é removida
apagando os arquivos copiados para `.github/` e `templates/`; confira cada arquivo
antes para não apagar configuração anterior do projeto.

## Referência

Projeto usado como referência funcional: [PedroVNeves/manual-claude](https://github.com/PedroVNeves/manual-claude).
O repositório de origem consultado não trazia um arquivo de licença; por isso, esta
versão documenta a referência e implementa os fluxos com arquivos e redação próprios,
sem redistribuir o texto-fonte.
