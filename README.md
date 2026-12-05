# Flutter Essentials

![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.13-0175C2?logo=dart&logoColor=white)
![Platforms](https://img.shields.io/badge/platforms-Android%20%7C%20iOS-lightgrey)

A mobile app I built while learning Flutter fundamentals. It brings together state management, REST API calls, video playback and a layered **Clean Architecture** (domain → infrastructure → presentation) in three small features.

<!--
## Screenshots

| Chat | Discover |
|:---:|:---:|
| <img src="docs/screenshots/chat.png" width="250"> | <img src="docs/screenshots/discover.png" width="250"> |
-->

## Features

### 💬 Yes/No Chat
A chat screen where you can ask a question. Any message ending in `?` gets a reply from the [yesno.wtf](https://yesno.wtf) API: a "yes", "no" or "maybe" answer with an animated GIF.
- `Provider` + `ChangeNotifier` for state
- `Dio` for HTTP requests
- Auto-scroll to the latest message and network image loading states

### 🎬 Discover (vertical video feed)
A short-video feed with vertical swipe between full-screen looping videos, like the social apps you know.
- `video_player` with local assets
- `PageView` with vertical scrolling
- Like and view counters with compact number formatting (`intl`), e.g. `21M`
- Animated buttons (`animate_do`) and a gradient overlay so captions stay readable

### 🔢 Counter Challenge
A counter with increment, decrement and reset, written with Dart 3 `switch` expressions and enums.

## Architecture

Both the chat and the video feed follow the same layered structure. Dependencies only point **inward, toward the domain**:

```
presentation  ──►  domain  ◄──  infrastructure
(UI, providers)    (entities,    (Dio, models,
                    contracts)    implementations)
```

```
lib/
├── config/            # Theme and helpers (number formatting)
├── domain/            # Pure Dart: no Flutter, no HTTP
│   ├── entities/      # Message, VideoPost
│   ├── datasources/   # Abstract contracts
│   └── repositories/  # Abstract contracts
├── infrastructure/    # Implementation details
│   ├── models/        # JSON → entity mapping (YesNoModel, LocalVideoModel)
│   ├── datasources/   # YesNoApiDatasourceImpl (Dio), LocalVideoDatasourceImpl
│   └── repositories/  # ChatRepositoryImpl, VideoPostRepositoryImpl
├── presentation/      # Screens, widgets and providers
├── shared/            # Local mock data
└── main.dart          # Composition root: wires implementations to contracts
```

- **Providers depend only on abstract repositories.** They never touch Dio or the data source directly.
- **Models translate external data into domain entities.** If the API changes, only the model changes.
- **`main.dart` is the only place where concrete implementations are created.** Swapping the local video source for a real API means changing one line.

## Tech stack

| Package | Purpose |
|---|---|
| [provider](https://pub.dev/packages/provider) | State management |
| [dio](https://pub.dev/packages/dio) | HTTP client |
| [video_player](https://pub.dev/packages/video_player) | Video playback |
| [intl](https://pub.dev/packages/intl) | Number formatting |
| [animate_do](https://pub.dev/packages/animate_do) | Animations |

Material 3 dark theme with a configurable seed color.

## Getting started

### Requirements
- Flutter **3.47** or later (Dart **3.13**)
- An Android emulator or device, or an iOS simulator or device (Xcode required)

### Run it
```bash
git clone https://github.com/Nicolasp-dev/flutter_essentials.git
cd flutter_essentials
flutter pub get
flutter run
```

> There is no navigation between screens yet. To switch between **Chat** and **Discover**, change `home:` in [`lib/main.dart`](lib/main.dart).

## What I practiced

- Composing layouts with Flutter widgets (`Stack`, `PageView`, `ListView`, `AspectRatio`, decorations)
- Managing state with `Provider` and `ChangeNotifier`, and wiring dependencies through constructors
- Consuming a REST API and mapping JSON to typed models
- Splitting an app into domain, infrastructure and presentation layers
- Managing widget lifecycles (`initState` / `dispose`) for controllers and video players
- Optimizing video assets for mobile decoders (4K → 720p)

## Roadmap

- [ ] Navigation between screens (`go_router`)
- [ ] Error handling for network failures in the chat
- [ ] Real pagination in the video feed
- [ ] Play only the visible video in the feed
- [ ] Unit tests for repositories and providers
