---
name: memoria
description: Consulta, resume e revisa a memória Markdown mantida dentro do projeto.
---

# Consultar memória do projeto

Arquivo solicitado: `$ARGUMENTS`. A memória reside em `.copilot/memoria/`:
`projeto.md`, `preferencias.md`, `decisoes.md`, `estado.md` e `diario.md`.

1. Se a pasta não existir, informe e sugira `/iniciar`.
2. Sem argumento, resuma a visão do projeto, preferências, decisões recentes, estado
   e últimas entradas do diário. Com um nome, aceite somente um dos cinco nomes de
   arquivo e mostre seu conteúdo.
3. Pergunte se existe algo desatualizado, incorreto ou faltando. Edite somente o que
   o usuário pedir ou aprovar e mostre as mudanças.
4. Não duplique entradas, não transforme suposições em fatos e não salve segredos.
   Registre preferências com contexto/data quando apropriado.
