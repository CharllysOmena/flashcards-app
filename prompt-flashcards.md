# App de Flashcards — especificação para implementação

Construa um app Flutter (Android e iOS) de flashcards de vocabulário. Ele é 100% local: sem backend, sem conta de usuário, sem analytics. Siga o `AGENTS.md` na raiz do repositório para arquitetura, nomes, DI, testes e lints. Este documento define o produto e os pontos em que a implementação precisa ser específica.

O `AGENTS.md` veio de um template e a tabela de dependências dele lista bibliotecas que este app não precisa (`dio`, `geolocator`, `flutter_secure_storage`, `mask_text_input_formatter`, `flutter_litert`, `image`). Não as adicione. Ao terminar, atualize as seções 1, 2 e 16 do `AGENTS.md` para refletir este app.

## O produto

O usuário cadastra palavras com suas traduções e treina a memória virando cards. Para manter a constância, ele agenda lembretes que disparam uma notificação local no horário escolhido; cada lembrete define quantas palavras serão treinadas naquela sessão. O app registra os dias em que houve treino para o usuário ver sua regularidade.

## Fluxo

1. **Primeira abertura:** onboarding simples de 2 ou 3 páginas explicando a dinâmica (cadastrar palavras, treinar, agendar lembretes), com botão para concluir. Depois de concluído, nunca mais aparece.
2. **Home:** listagem de todas as palavras (palavra e tradução), com botão para adicionar. Cada item pode ser editado ou excluído. A Home também dá acesso à área de treino.
3. **Área de treino:** mostra os lembretes cadastrados, permite criar, editar e excluir lembretes, iniciar um treino manual e abrir o histórico.
4. **Sessão de treino:** percorre as palavras em ordem aleatória. O card mostra a palavra; ao tocar, revela a tradução; o usuário marca "Lembrei" ou "Não lembrei" e avança. Ao final, um resumo com total treinado e acertos. O card é animado: entra na tela com movimento, vira em 3D no eixo vertical ao revelar a tradução (frente e verso distintos, conteúdo trocando no meio do giro) e sai para o lado ao responder; com "reduzir movimento" ativo no sistema, use fades. O estado de "virado" fica no bloc; o widget só anima a transição.
5. **Notificação:** ao tocar na notificação de um lembrete, o app abre direto a sessão de treino com a quantidade de palavras daquele lembrete, inclusive quando o app estava fechado.

## Regras de negócio

- **Palavra:** termo e tradução são obrigatórios (após `trim`). Tem `id` e data de criação.
- **Treino manual:** treina todas as palavras cadastradas, embaralhadas.
- **Treino por lembrete:** sorteia N palavras entre as cadastradas, onde N é a quantidade do lembrete. Se houver menos de N palavras, treina todas.
- **Sem palavras cadastradas:** a sessão não inicia; mostre um estado vazio que leva ao cadastro.
- **Lembrete:** horário (hora e minuto), dias da semana (pelo menos um) e quantidade de palavras (mínimo 1). O usuário pode ter vários lembretes.
- **Histórico:** concluir uma sessão registra o dia. Há um registro por dia civil; sessões adicionais no mesmo dia somam ao registro existente (palavras treinadas e acertos). Sessão abandonada no meio não registra.
- **Tela de histórico:** calendário em grade de 7 colunas destacando os dias com treino.

## Persistência

Use `shared_preferences` atrás de um contrato `PreferencesService` (`getBool`, `getString`, `setBool`, `setString`, `remove`). Cada repositório guarda sua coleção como uma lista JSON em uma única chave, lendo a lista inteira e regravando a cada mutação. Os volumes são pequenos, então não use banco de dados.

Repositórios esperados, com interface em `domain/repositories/` e implementação em `data/repositories/`: palavras, lembretes, histórico de treino e onboarding (flag de "já viu").

## Notificações locais

Use `flutter_local_notifications`, `timezone` e `flutter_timezone`, atrás de um contrato `NotificationService` injetado nos blocs.

- Na inicialização, carregue os fusos e defina o local com `FlutterTimezone.getLocalTimezone()`, com fallback para `America/Sao_Paulo`.
- Agende com `zonedSchedule`, uma notificação por dia da semana do lembrete, usando `matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime` para repetir semanalmente e `AndroidScheduleMode.inexactAllowWhileIdle`.
- O `payload` é o `id` do lembrete. O id numérico da notificação deve ser determinístico a partir do id do lembrete e do dia, para que seja possível cancelar sem guardar estado extra.
- Salvar um lembrete cancela os agendamentos antigos dele e agenda de novo. Excluir um lembrete cancela os agendamentos dele.
- Peça a permissão de notificação quando o usuário salvar o primeiro lembrete, não na abertura do app.
- O serviço expõe `getLaunchPayload()` (app aberto pela notificação) e um callback `onSelect` (toque com o app em execução). O `main.dart` usa os dois para navegar até a sessão de treino do lembrete.
- Falhas do plugin não podem derrubar o app: o serviço as absorve.

Android: declare `POST_NOTIFICATIONS`, `RECEIVE_BOOT_COMPLETED` e os receivers `ScheduledNotificationReceiver` e `ScheduledNotificationBootReceiver` do plugin no `AndroidManifest.xml`, para os lembretes sobreviverem a um reboot.

## Navegação

`go_router` com um `redirect` global: se o onboarding ainda não foi visto, qualquer rota vai para o onboarding guardando o destino original em um parâmetro `from`, e ao concluir o usuário segue para esse destino. Isso importa porque a primeira abertura pode vir de uma notificação.

Rotas esperadas: onboarding, home (lista de palavras), formulário de palavra (novo e edição), área de treino, formulário de lembrete (novo e edição), sessão de treino (manual ou por id de lembrete) e histórico.

## Testabilidade

O embaralhamento e o relógio precisam ser injetáveis: o bloc da sessão recebe a fonte de aleatoriedade e o repositório de histórico recebe a data atual por dependência, para que os testes sejam determinísticos. Escreva fakes de todos os contratos em `test/fakes/`.

Cubra com testes: cada bloc, cada repositório, o mapeamento de payload de notificação para rota inicial, e widget tests das telas principais (lista, sessão de treino, formulário de lembrete).

## Stack

Flutter stable com Dart `^3.13.2`. Dependências: `flutter_bloc`, `bloc`, `freezed_annotation`, `json_annotation`, `get_it`, `go_router`, `shared_preferences`, `flutter_local_notifications`, `timezone`, `flutter_timezone`, `intl`. Dev: `freezed`, `json_serializable`, `build_runner`, `flutter_lints`.

## Interface

Textos em português do Brasil. Material 3, visual limpo, orientação retrato. Cores e tema centralizados em `presenter/shared/`.

## Pronto quando

`dart run build_runner build --delete-conflicting-outputs`, `flutter analyze --fatal-infos` e `flutter test` passam sem erros, e o fluxo completo funciona em um dispositivo: onboarding, cadastro de palavra, treino manual, criação de lembrete, notificação recebida e toque abrindo a sessão, dia marcado no histórico.

Antes de escrever código, apresente a lista de entities, contratos, blocs e rotas que pretende criar e aguarde a confirmação.
