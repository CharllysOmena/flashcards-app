<p align="center">
  <img src="assets/branding/wordmark.png" alt="Verso" height="64">
</p>

<p align="center">
  <strong>Flashcards de vocabulário que vivem só no seu celular.</strong><br>
  Sem conta, sem backend, sem analytics — só suas palavras, sessões curtas e um lembrete na hora certa.
</p>

<p align="center">
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-3.47-02569B?logo=flutter&logoColor=white">
  <img alt="Dart" src="https://img.shields.io/badge/Dart-3.13-0175C2?logo=dart&logoColor=white">
  <img alt="Estado" src="https://img.shields.io/badge/estado-BLoC-1F3A33">
  <img alt="Plataformas" src="https://img.shields.io/badge/plataformas-Android%20%7C%20iOS-3E7D6B">
  <img alt="Testes" src="https://img.shields.io/badge/testes-198%20passando-3E7D6B">
</p>

<p align="center">
  <a href="README.md">English</a> · <b>Português</b>
</p>

<p align="center">
  <img src="docs/screenshots/banner.png" alt="Telas do Verso: lista de palavras, card virado e calendário de treinos" width="820">
</p>

---

## Sobre

**Verso** é um app Flutter para aprender vocabulário de outros idiomas. Você anota as
palavras que encontra, vira cards em sessões de um a dois minutos e agenda treinos que
avisam por notificação local. Tudo fica guardado no aparelho: sem cadastro, sem
servidor e sem rastreamento.

O produto foi pensado em torno de três ideias:

- **Curto e frequente vence longo e raro** — uma sessão leva um ou dois minutos e o
  app acompanha a sequência de dias, não horas acumuladas.
- **Treinar o que você realmente esquece** — cada palavra guarda contadores e os
  últimos resultados, e uma função de pontuação escolhe as que precisam de atenção.
- **Privado por padrão** — persistência 100% local; interface em português.

## Telas

<table>
  <tr>
    <th>Onboarding</th>
    <th>Lista de palavras</th>
    <th>Nova palavra</th>
    <th>O que treinar</th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/01-onboarding.png" width="200"></td>
    <td><img src="docs/screenshots/02-words.png" width="200"></td>
    <td><img src="docs/screenshots/03-word-form.png" width="200"></td>
    <td><img src="docs/screenshots/04-word-filter.png" width="200"></td>
  </tr>
  <tr>
    <th>Card — frente</th>
    <th>Card — verso</th>
    <th>Resumo da sessão</th>
    <th>Treinos</th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/05-card-front.png" width="200"></td>
    <td><img src="docs/screenshots/06-card-back.png" width="200"></td>
    <td><img src="docs/screenshots/07-summary.png" width="200"></td>
    <td><img src="docs/screenshots/08-training.png" width="200"></td>
  </tr>
  <tr>
    <th>Agendar treino</th>
    <th>Histórico do treino</th>
    <th>Calendário e sequência</th>
    <th></th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/09-training-form.png" width="200"></td>
    <td><img src="docs/screenshots/10-training-log.png" width="200"></td>
    <td><img src="docs/screenshots/11-history.png" width="200"></td>
    <td></td>
  </tr>
</table>

## Funcionalidades

- **Banco de palavras** — termo, tradução, idioma (10 disponíveis) e classe gramatical
  opcional (substantivo, verbo, expressão…). Busca por palavra ou tradução.
- **Idioma ativo** — um seletor global no topo das abas filtra a lista de palavras, o
  treino manual e os treinos agendados.
- **Sessões de cards** — toque para virar e depois arraste ou toque em *Lembrei* /
  *Não lembrei*. O resumo mostra o placar, as palavras para rever e a sequência da semana.
- **Escolha o que treinar** — todas, **recomendadas**, as erradas na última vez ou as
  nunca treinadas.
- **Motor de recomendação** — um use case em Dart puro
  ([`recommend_words.dart`](lib/domain/usecases/recommend_words.dart)) pontua cada palavra:
  `0,5 × taxa de erro suavizada + 0,35 × erros recentes ponderados + 0,15 × tempo sem ver`
  (dias desde o último treino, limitado a 14). Empates são desfeitos aleatoriamente para
  as sessões não se repetirem.
- **Treinos agendados** — horário, dias da semana, quantidade de palavras, idioma e
  classe. Cada um vira uma notificação local semanal que abre direto na sessão.
- **Histórico** — registro por treino dos dias feitos e perdidos e um calendário mensal
  com a sequência atual.

## Arquitetura

O app segue o [guia oficial de arquitetura do Flutter](https://docs.flutter.dev/app-architecture):
camadas (UI → lógica → dados), MVVM com BLoC como ViewModel e **fluxo de dados
unidirecional** — o estado sobe dos repositórios para os widgets, os eventos descem.

```mermaid
flowchart TB
  subgraph presenter["presenter/ — camada de UI (feature-first)"]
    W["Páginas e widgets<br/>(renderizam estado, emitem eventos)"]
    B["BLoCs<br/>(eventos e estados freezed)"]
  end
  subgraph domain["domain/ — Dart puro"]
    E["Entities"]
    R["Contratos de repositório e serviço"]
    U["Use cases<br/>recommendWords · calculateStreak · buildTrainingLog"]
  end
  subgraph data["data/ — implementações"]
    RI["*RepositoryImpl + DTOs"]
    S["SharedPreferencesService<br/>LocalNotificationService"]
  end
  W -- eventos --> B
  B -- estado --> W
  B --> R
  B --> U
  RI -. implementa .-> R
  RI --> S
  S --> P[("shared_preferences")]
  S --> N[("flutter_local_notifications")]
  DI["app_module.dart<br/>composition root (GetIt + go_router)"] -.-> B
  DI -.-> RI
```

**Decisões principais**

| Decisão | Por quê |
|---|---|
| `domain/` em Dart puro (sem Flutter nem plugins) | Regras de negócio (recomendação, sequência, histórico) testadas sem dispositivo nem platform channels. |
| Interfaces de repositório em `domain/`, `*Impl` em `data/` | BLoCs dependem de abstrações; testes injetam fakes, nunca mocks de classes concretas. |
| Repositórios são a fonte única da verdade e expõem `Stream`s | Todas as telas reagem aos mesmos dados — editar uma palavra atualiza lista, filtros e contadores sem refresh manual. |
| UI é função do estado | Nenhum `TextEditingController` espelhando estado do BLoC; formulários sincronizam a partir do estado. |
| Tudo imutável com `freezed` | Entities, DTOs, eventos e estados com `copyWith`/`==`/`toJson` gerados — nada escrito à mão. |
| DTOs separados das entities | O formato salvo evolui sem afetar o domínio (ex.: palavras e treinos antigos sem idioma são lidos como inglês). |
| `GetIt` só no composition root | Widgets recebem dependências por construtor ou `BlocProvider`; BLoCs são factories, serviços e repositórios lazy singletons. |
| `go_router` com `StatefulShellRoute` | Cada aba mantém sua pilha de navegação; o payload da notificação vira um deep link para a sessão. |
| Serviços de plataforma atrás de contratos (`NotificationService`, `PreferencesService`, `Clock`) | Lógica dependente de tempo é determinística nos testes, e o app segue funcionando onde um plugin não existe. |

**Estrutura de pastas**

```
lib/
├── main.dart              # bootstrap: DI, notificações, router
├── app_module.dart        # composition root (GetIt + rotas)
├── domain/                # Dart puro
│   ├── entities/          # Word, Training, TrainingRecord, Language, WordFilter…
│   ├── repositories/      # contratos abstratos
│   ├── services/          # Clock, NotificationService, PreferencesService
│   └── usecases/          # recommend_words, calculate_streak, build_training_log
├── data/
│   ├── models/            # *.dto.dart (json_serializable + freezed)
│   ├── repositories/      # *RepositoryImpl, JsonListStore
│   └── services/          # shared_preferences e notificações locais
└── presenter/             # uma pasta por feature
    ├── words/  training/  session/  history/  language/  onboarding/
    │   └── bloc/ pages/ widgets/ <feature>_module.dart
    └── shared/            # tema, cores, widgets reutilizáveis
```

## Stack

| | |
|---|---|
| **Estado** | `flutter_bloc`, `bloc` |
| **Modelos / codegen** | `freezed`, `json_serializable`, `build_runner` |
| **DI / navegação** | `get_it`, `go_router` |
| **Persistência** | `shared_preferences` (atrás de `PreferencesService`) |
| **Notificações** | `flutter_local_notifications`, `timezone`, `flutter_timezone` |
| **Formatação** | `intl` (datas em pt_BR) |
| **Design** | Tema próprio com Fraunces + Inter; ícone e splash gerados a partir de `assets/branding/` |

## Qualidade

- **198 testes** em 27 arquivos: testes unitários para cada BLoC, repositório, serviço e
  use case (com fakes escritos à mão em `test/`), além de widget tests de telas,
  navegação e resolução de DI.
- `flutter analyze` limpo com `flutter_lints` e regras mais rígidas
  (`discarded_futures`, `use_build_context_synchronously`, `prefer_const_constructors`…).

## Como rodar

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run                # Android / iOS
flutter test
flutter analyze
```

> Os prints acima foram feitos a partir do build web (`flutter build web`) numa
> viewport mobile de 390×844 com dados de demonstração. Notificações funcionam só no mobile.

## Próximos passos

- Fluxo "Salvar e adicionar outra" no formulário de palavra
- Tema escuro
- Sequência e calendário por idioma
- Assinatura de release e pipeline de CI (analyze + test a cada push)

## Autor

Feito por **Charllys Omena** — [GitHub](https://github.com/CharllysOmena).
