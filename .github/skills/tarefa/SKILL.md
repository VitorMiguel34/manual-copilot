---
name: tarefa
description: Conduz uma mudança de software por entendimento, spec, plano, passos aprovados, implementação verificada e fechamento.
---

# Tarefa estruturada

Pedido ou argumento: `$ARGUMENTS`. Se estiver vazio, pergunte qual é a tarefa. Se
houver tarefa em andamento em `estado.md`, pergunte se deve continuá-la.

## 1. Entender

Leia a memória relevante, specs existentes e código relacionado sem editar. Pergunte
até compreender problema, usuários, resultado esperado, critérios de sucesso,
limites, erros/casos de borda e documentos de referência. Agrupe perguntas
independentes em rodadas curtas. Resuma o entendimento e espere confirmação.

Se a memória do projeto não existir, recomende `/iniciar`. Para mudança visual,
consulte a preferência já registrada; se não houver, pergunte se há uma skill de
design disponível ou referências visuais desejadas.

## 2. Especificar

Encontre o próximo número livre e prepare
`specs/NNN-nome/spec.md`, usando `templates/spec.md`. Descreva necessidade e
comportamento, não detalhes prematuros de implementação. Inclua critérios de aceite
observáveis, exclusões, riscos de comportamento e dúvidas abertas. Mostre o documento
e espere aprovação.

## 3. Planejar

Prepare `plano.md` a partir de `templates/plano.md`: abordagem, alternativas,
arquivos, interfaces/dados, dependências, riscos e verificações. Peça decisão quando
houver alternativas relevantes e registre a escolha em `decisoes.md`. Aguarde
aprovação do plano.

## 4. Definir passos

Prepare `tarefas.md` a partir de `templates/tarefas.md`. Cada passo deve ser pequeno,
verificável e independente o bastante para uma proposta de commit. Mostre ordem,
verificação e mensagem sugerida; aguarde aprovação. Pergunte sobre branch se a
preferência não estiver registrada.

## 5. Implementar um passo por vez

Para cada passo aprovado:

1. Informe o passo que vai executar; altere somente o escopo aprovado.
2. Examine o diff completo e rode testes, lint, typecheck ou build disponíveis e
   pertinentes. Compare resultado com spec e plano; reporte falhas reais.
3. Mostre arquivos e resumo, verificações, desvios e mensagem de commit proposta.
4. Espere aprovação explícita antes de commitar. Não use coautoria automática.
5. Depois da aprovação e commit, marque a tarefa e atualize estado, diário, decisões
   e preferências se necessário.
6. Pergunte separadamente sobre push e se deve iniciar o próximo passo.

Se o plano ou a spec precisar mudar, interrompa, proponha o ajuste documental e
aguarde aprovação antes de continuar.

## 6. Fechar

Confira cada critério de aceite e explique como foi verificado. Marque os documentos
como concluídos e atualize estado, diário e visão do projeto se necessário. Sugira
`/analisar` como etapa opcional. Não faça push sem uma aprovação específica.
