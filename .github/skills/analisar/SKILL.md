---
name: analisar
description: Define o escopo de mudanças e orienta uma revisão independente, sem aplicar correções.
---

# Revisão independente

Escopo solicitado: `$ARGUMENTS`. Não apresente opinião sobre a qualidade do código
antes da revisão e não aplique correções.

1. Se não houver argumento, obtenha commits desde o início do dia e mudanças não
   commitadas. Com argumento, interprete período, intervalo Git ou pasta; pergunte
   se não estiver claro. Se não houver mudanças no escopo, peça outro escopo.
2. Encontre specs relacionadas e caminhos de instruções/memória que documentem as
   convenções. Mostre uma linha com base, commits, mudanças não commitadas e specs.
3. Prepare uma mensagem para uma sessão nova contendo somente: raiz absoluta,
   intervalo/base, lista de commits, presença de mudanças não commitadas, specs,
   arquivos de convenções e data. Não acrescente opiniões, intenção do autor nem
   direcionamento sobre possíveis achados.
4. Peça ao usuário que abra outra sessão na raiz do projeto com
   `copilot --agent analista` e envie essa mensagem. O CLI não cria essa sessão
   separada automaticamente por meio desta skill.
5. Quando o usuário trouxer o relatório, salve-o sem alterar o conteúdo em
   `.copilot/analises/AAAA-MM-DD.md`; se já existir, use sufixo `-2`, `-3` etc.
6. Resuma a contagem por gravidade e enumere achados críticos/importantes com
   `arquivo:linha`. Pergunte quais devem virar tarefas; não corrija nenhum sem
   autorização. Registre a análise no diário com permissão.

O revisor deve apontar evidência conferida no código, executar somente verificações
já configuradas e tratar incertezas como incertezas. A falta de achados não prova
ausência de problemas.
