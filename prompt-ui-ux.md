# App de Flashcards — briefing de UI/UX

Preciso do design de interface de um app mobile (Android e iOS, orientação retrato) de flashcards de vocabulário. Desenhe todas as telas descritas abaixo em alta fidelidade, com os estados de cada uma, e especifique as animações do card de treino com detalhe suficiente para um desenvolvedor Flutter implementar sem adivinhar. Os textos da interface são em português do Brasil.

## O produto

O usuário cadastra palavras com suas traduções e treina a memória virando cards, um por vez. Para manter a constância, ele agenda lembretes: cada lembrete tem dias da semana, horário e a quantidade de palavras a treinar, e dispara uma notificação local que abre o treino direto. O app marca em um calendário os dias em que houve treino.

Tudo é local, sem login, sem conta e sem nuvem. É um app pessoal e pequeno, usado em sessões curtas de um ou dois minutos, várias vezes por semana. Quem usa está estudando um idioma por conta própria e quer algo calmo e rápido, sem gamificação barulhenta.

O nome ainda é provisório ("Flashcards"); se propuser um nome ou uma marca tipográfica, mantenha simples.

## Direção visual

A estética parte de outro app meu, o Toc Toc, e este deve parecer da mesma família: calmo, com cara de papel, tons de verde acinzentado, quase sem sombra, tipografia serifada nos títulos. A sensação é de um caderno bem cuidado, não de um jogo. O único momento em que a interface se permite ser expressiva é o card de treino.

**Cores (tema claro):**

| Papel | Hex | Uso |
|---|---|---|
| Fundo | `#EEF1EC` | fundo das telas |
| Painel | `#FBFAF6` | cards, app bar, superfícies |
| Tinta | `#22261F` | texto principal |
| Tinta suave | `#5B6058` | texto secundário, ícones |
| Linha | `#D9DCD2` | bordas e divisores |
| Verde profundo | `#223B33` | botão principal, destaques |
| Confirmação | `#3E7C6C` | acerto, dia treinado, estado positivo |
| Confirmação (fundo) | `#E4EFE9` | fundo de itens positivos, chip selecionado |
| Alerta | `#B3492E` | erro, exclusão, "não lembrei" |
| Alerta (fundo) | `#F5E6DF` | fundo de itens de alerta |
| Chip desligado | `#EDEFE7` | chip não selecionado, fundos de ícone |

**Tipografia:** Fraunces (serifada) para títulos e para a palavra no card; Inter para todo o resto. Títulos com peso médio e leve tracking negativo; corpo em 13 a 16 px.

**Formas e componentes:**

- Cantos arredondados de 16 px em cards e botões, 20 px em chips, 12 px em blocos de ícone.
- Sombra quase inexistente: no máximo um blur suave de 10 px com 6% de preto. A separação vem de cor e borda, não de elevação.
- Botão principal: largura total, 56 px de altura, fundo verde profundo, texto claro (`#F5F3EC`) em peso 700. Botão secundário: contorno na cor de linha. Botão fantasma: só texto em tinta suave.
- Itens de lista: card painel com uma borda esquerda de 3 px colorida que indica estado.
- Chips em formato de pílula para seleção (dias da semana).
- App bar plana, na cor do painel, título centralizado.

## Telas

### 1. Onboarding

Aparece só na primeira abertura. Duas ou três páginas deslizáveis, cada uma com uma ilustração simples ou um mini card demonstrativo, um título em Fraunces e uma frase curta: cadastrar palavras, treinar virando os cards, agendar lembretes. Indicador de página, botão principal "Começar" na última e opção discreta de pular. Fundo na cor do painel, muito espaço em branco.

### 2. Home — lista de palavras

É a tela principal. Mostra todas as palavras cadastradas, cada item com a palavra em destaque e a tradução abaixo ou ao lado em tinta suave. Um botão flutuante adiciona palavra. Cada item pode ser editado (toque ou menu) e excluído (deslizar para o lado com confirmação).

A Home precisa dar acesso evidente à área de treino e deixar "Treinar agora" a um toque de distância; proponha como (um card de destaque no topo com o total de palavras e o botão de treinar, uma barra de navegação inferior com Palavras e Treino, ou outra solução que achar melhor).

Estados: lista vazia (convite para cadastrar a primeira palavra), lista com poucas palavras, lista longa. Se couber sem poluir, um campo de busca.

### 3. Formulário de palavra

Criar e editar. Dois campos: palavra e tradução, ambos obrigatórios. Botão principal "Salvar". Mostre o estado de erro de validação. Pense em quem cadastra várias palavras em sequência: depois de salvar, deve ser fácil adicionar a próxima.

### 4. Área de treino

Reúne três coisas: o botão para iniciar um treino manual com todas as palavras, a lista de lembretes e a entrada para o histórico.

Cada lembrete mostra horário em destaque, os dias da semana e a quantidade de palavras (por exemplo "08:00 · seg qua sex · 10 palavras"), com editar e excluir. Um botão adiciona lembrete.

Estados: sem lembretes (explicar para que servem e convidar a criar), com vários lembretes, e sem nenhuma palavra cadastrada (treino indisponível, com atalho para cadastrar).

### 5. Formulário de lembrete

Criar e editar. Três entradas: horário (seletor de hora), dias da semana (sete chips, pelo menos um selecionado) e quantidade de palavras (stepper ou seletor numérico, mínimo 1). Botão principal "Salvar". Mostre o erro de "selecione ao menos um dia".

### 6. Sessão de treino

É o coração do app e a tela que mais importa. Um card grande e centralizado ocupa a maior parte da tela, com a palavra em Fraunces grande no centro. No topo, o progresso (por exemplo "3 de 10" com uma barra fina) e um botão para sair. Abaixo do card, um botão "Ver tradução".

Depois de virar, o card mostra a tradução, e os botões abaixo passam a ser "Não lembrei" e "Lembrei", lado a lado. Ao responder, o próximo card entra.

A animação deste card está detalhada na seção seguinte.

### 7. Resumo da sessão

Aparece ao terminar a última palavra. Mostra quantas palavras foram treinadas e quantas foram lembradas, com um selo ou carimbo de conclusão em verde de confirmação (no Toc Toc isso é um círculo com contorno de 3 px e um "✓" dentro). Uma faixa discreta pode indicar a sequência de dias treinados. Botões: "Concluir" e, de forma secundária, "Treinar de novo".

### 8. Histórico

Calendário mensal em grade de 7 colunas, com os dias treinados preenchidos em verde de confirmação e os demais neutros; o dia atual tem marcação própria. Navegação entre meses. Acima ou abaixo, números simples: dias treinados no mês e sequência atual. Estado vazio para quem ainda não treinou.

### 9. Notificação

Desenhe também o texto da notificação local do lembrete (título e corpo), por exemplo "Hora de treinar" / "10 palavras esperando por você".

## Animação do card de treino

A referência é o app Imposter, aquele jogo em que o celular passa de mão em mão e cada jogador toca no card para revelar sua palavra: o card surge na tela e, ao toque, vira em 3D mostrando o verso. Quero essa mesma sensação de objeto físico, com peso.

**Entrada.** O card não aparece do nada: ele chega de baixo ou da lateral com um leve movimento de escala (de cerca de 0,9 para 1) e uma pequena rotação que se endireita, em torno de 350 ms, com desaceleração no final. Atrás dele, uma ou duas bordas de cards empilhados sugerem que há mais por vir.

**Virada.** Ao tocar em "Ver tradução" ou no próprio card, ele gira 180° no eixo vertical com perspectiva real, em torno de 500 ms. Durante o giro o card se afasta levemente da superfície (escala até uns 1,04 e sombra um pouco maior) e assenta ao terminar. O conteúdo troca exatamente no meio do giro, quando o card está de perfil. Frente e verso precisam ser visualmente distintos para a revelação ter impacto: frente na cor do painel com a palavra em tinta; verso em verde profundo com a tradução em texto claro, e a palavra original pequena no topo como lembrança.

**Depois da virada.** O botão "Ver tradução" sai e os botões "Não lembrei" e "Lembrei" entram com um fade curto. Tocar no card de novo o desvira.

**Saída.** Ao responder, o card sai voando para o lado correspondente com uma leve rotação: para a direita com um tom de confirmação em "Lembrei", para a esquerda com um tom de alerta em "Não lembrei". O próximo card da pilha sobe e assume o lugar. Arrastar o card para os lados deve funcionar como alternativa aos botões, com o tom de cor aparecendo conforme o arrasto.

**Detalhes.** Um toque háptico leve na virada e na resposta. Para quem usa a opção de reduzir movimento do sistema, a virada vira um crossfade e a saída um fade simples.

Entregue essa sequência como storyboard quadro a quadro (entrada, frente parada, meio do giro, verso, saída para cada lado), com durações e curvas anotadas.

## O que entregar

- Todas as telas acima em alta fidelidade, tamanho de referência 390 × 844, com seus estados (vazio, preenchido, erro).
- O storyboard da animação do card.
- Uma folha de componentes: botões, item de lista de palavra, item de lembrete, chips, campos de formulário, card de treino (frente e verso), selo de conclusão, célula do calendário.
- O mapa de navegação entre as telas.

Onde a descrição deixar espaço, decida você e explique a escolha em uma linha. Priorize clareza e calma; o card de treino é o único lugar para chamar atenção.
