# AniVerse

A Flutter anime discovery app powered by the **AniList GraphQL API**, built with a feature-first, layered architecture and Riverpod for state management.

> **Status:** Phase 1 (Foundation) complete. Work in progress.

---


## What the app does (so far)

- Fetches **trending anime** from the AniList GraphQL API
- Shows them in a 2-column poster grid with cached cover images
- Collapsing large app bar built with slivers
- Handles **loading**, **error** and **retry** states
- Dark Material 3 theme

---

## Tech Stack

| Area | Technology | Why |
|---|---|---|
| Framework | Flutter (Material 3) | Cross-platform UI |
| API | AniList GraphQL (`https://graphql.anilist.co`) | Free, public, production-grade GraphQL API |
| GraphQL client | `graphql_flutter` | Queries, variables, built-in caching |
| State management / DI | `flutter_riverpod` | Provider-based state and dependency injection, easy to test |
| Navigation | `go_router` (added, wiring planned in the next phase) | Declarative routing, deep links |
| Images | `cached_network_image` | Disk and memory caching for posters |
| Loading UI | `shimmer` (added, to be used in the next phase) | Skeleton loading placeholders |

---

## Architecture

The project uses a **feature-first** structure, with three layers inside each feature.

```
lib/
├─ core/
│   ├─ network/        → GraphQL client provider
│   ├─ router/         → go_router config (planned)
│   └─ theme/          → colors, ThemeData (planned)
├─ features/
│   └─ discover/
│       ├─ data/          → GraphQL queries + repository
│       ├─ domain/        → pure Dart models (Anime)
│       └─ presentation/  → screens, widgets, Riverpod providers
└─ main.dart
```

### Layers

- **data**: the only place that knows about GraphQL. Contains query strings and the `AnimeRepository`.
- **domain**: plain Dart models with no dependency on Flutter or the API.
- **presentation**: UI and Riverpod providers.

### Data flow

```
UI (DiscoverScreen)
   ↓ ref.watch
trendingProvider (FutureProvider)
   ↓
AnimeRepository
   ↓
GraphQLClient (graphql_flutter)
   ↓
AniList GraphQL API
```

If the API ever changes, only the data layer needs to change. The UI and models stay the same.

---

## Key Concepts Used

### GraphQL
- **Queries with variables**: `$page` and `$perPage` are passed from Dart instead of being hard-coded in the query string.
- **Field selection**: the query asks only for the fields the UI needs (`id`, `title`, `coverImage`, `averageScore`), which avoids over-fetching.
- **Pagination metadata**: `pageInfo { hasNextPage currentPage }` is already requested, ready for infinite scroll.
- **Fetch policy**: `FetchPolicy.cacheFirst` checks the cache before going to the network.

### Riverpod
- `Provider` for the GraphQL client and repository (dependency injection)
- `FutureProvider` for async data, exposing `loading`, `data` and `error` through `.when()`
- `ref.invalidate()` to power the Retry button

### Flutter UI
- `CustomScrollView` with `SliverAppBar.large` and `SliverGrid.builder`, so the grid is lazy-built inside a single scroll area
- `ConsumerWidget` for rebuilding on provider changes
- `CachedNetworkImage` with a placeholder

---

## Challenges and Solutions

| Challenge | Solution |
|---|---|
| **API rate limits**: AniList limits requests per minute (around 90, which can vary) | Use `cacheFirst` fetch policy now. Debounced search and a persistent offline cache are planned. |
| **Inconsistent title data**: some anime have no English title | Fallback chain in `Anime.fromJson`: `english → romaji → 'Unknown'` |
| **Nullable fields** (`averageScore`, `coverImage.color`) | Modelled as nullable in the domain model, so the UI never crashes on missing data |
| **Grid inside a scrollable layout**: nesting `GridView` in `ListView` causes layout and performance problems | Used slivers (`CustomScrollView` + `SliverGrid`) so there is a single scrollable and items are built lazily |
| **Network failures** | `FutureProvider.when(error:)` shows a message and a Retry button that re-runs the query via `ref.invalidate` |
| **Keeping API code out of the UI** | Repository pattern, with the GraphQL client injected through Riverpod |

---

## Getting Started

### Prerequisites
- Flutter SDK (stable channel)
- Android Studio or VS Code with the Flutter extension

### Run

```bash
git clone https://github.com/<your-username>/aniverse.git
cd aniverse
flutter pub get
flutter run
```

No API key is required, because the AniList public queries used here are open.

> For release builds on Android, make sure `android/app/src/main/AndroidManifest.xml` contains:
> `<uses-permission android:name="android.permission.INTERNET"/>`

---

## Roadmap

- [x] **Phase 1: Foundation.** Project setup, feature-first architecture, GraphQL client, trending grid, loading/error states
- [ ] Pagination (infinite scroll using `hasNextPage`)
- [ ] `go_router` with bottom navigation (Discover, Search, Watchlist, Profile)
- [ ] Detail screen (Hero animation, slivers, dynamic colors from cover image)
- [ ] Shimmer loading skeletons
- [ ] Search with debounce
- [ ] Firebase Auth and Firestore watchlist (Watching / Completed / Planned)
- [ ] Taste Profile (custom-painted radar chart)
- [ ] Airing calendar with countdowns
- [ ] Offline cache (Drift or Isar)
- [ ] Unit, widget and golden tests
- [ ] CI/CD with GitHub Actions and flavors (dev/prod)

---

## Folder Reference

| Path | Purpose |
|---|---|
| `lib/core/network/graphql_client.dart` | Provides the configured `GraphQLClient` |
| `lib/features/discover/domain/anime.dart` | `Anime` model and JSON parsing |
| `lib/features/discover/data/discover_queries.dart` | GraphQL query strings |
| `lib/features/discover/data/anime_repository.dart` | Runs queries and maps results to models |
| `lib/features/discover/presentation/discover_providers.dart` | Riverpod providers for the Discover screen |
| `lib/features/discover/presentation/discover_screen.dart` | Discover UI and `AnimeCard` |
| `lib/main.dart` | App entry point, `ProviderScope`, theme |

---

## Credits

- Data provided by [AniList](https://anilist.co) via their public GraphQL API.
- This project is not affiliated with AniList.

## License

MIT (add a `LICENSE` file to your repo)