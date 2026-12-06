---
name: commit
description: Inspeciona alterações do Git e prepara um commit explícito, com lista de arquivos e mensagem aprovadas pelo usuário.
---

# Preparar commit

Argumento ou observação: `$ARGUMENTS`.

1. Leia `git status`, `git diff` e `git diff --staged`. Não mude arquivos ainda.
2. Avise sobre segredos, arquivos gerados, binários ou mudanças de assuntos distintos;
   pergunte como tratar itens ambíguos. Nunca inclua segredos.
3. Siga o estilo já aprovado em `.copilot/memoria/preferencias.md`. Se estiver
   indefinido, pergunte idioma e padrão e registre a resposta com autorização.
4. Mostre caminhos exatos a incluir e excluir e uma mensagem proposta. Espere
   aprovação explícita; incorpore as edições solicitadas.
5. Após aprovação, use `git add` apenas nos caminhos aprovados e execute `git commit`.
   Não use `--no-verify`. Se um hook falhar, reporte o erro e pare.
6. Pergunte separadamente se o usuário quer fazer push. Não faça push sem aprovação.
7. Após a ação autorizada, atualize o diário e estado do projeto.

Nunca use `git add .` às cegas, nunca inclua trailer de coautoria do Copilot e nunca
trate uma aprovação anterior como autorização para novo commit ou push.
