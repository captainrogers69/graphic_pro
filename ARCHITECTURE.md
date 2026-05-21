# testql — Architecture & File Reference

A production-ready GraphQL setup for Flutter using type-safe codegen, the BLoC pattern, and a clean layered architecture.

---

## Table of Contents

1. [Package Dependencies](#1-package-dependencies)
2. [Folder Structure](#2-folder-structure)
3. [File-by-File Reference](#3-file-by-file-reference)
   - [Root config](#root-config)
   - [lib/main.dart](#libmaindart)
   - [lib/core/result.dart](#libcoreresultdart)
   - [lib/core/graphql/schema.graphql](#libcoregraphqlschemagraphql)
   - [lib/core/graphql/auth_link.dart](#libcoregraphqlauth_linkdart)
   - [lib/core/graphql/error_link.dart](#libcoregraphqlerror_linkdart)
   - [lib/core/graphql/client.dart](#libcoregraphqlclientdart)
   - [lib/features/country/graphql/queries.graphql](#libfeaturescountrygraphqlqueriesgraphql)
   - [lib/features/country/data/country_model.dart](#libfeaturescountrydatacountry_modeldart)
   - [lib/features/country/data/country_repository.dart](#libfeaturescountrydatacountry_repositorydart)
   - [lib/features/country/presentation/country_state.dart](#libfeaturescountrypresentationcountry_statedart)
   - [lib/features/country/presentation/country_cubit.dart](#libfeaturescountrypresentationcountry_cubitdart)
   - [lib/features/country/presentation/country_page.dart](#libfeaturescountrypresentationcountry_pagedart)
   - [Generated files](#generated-files)
4. [Data Flow](#4-data-flow)
5. [How to Add a New Feature](#5-how-to-add-a-new-feature)
6. [TODOs / Extension Points](#6-todos--extension-points)

---

## 1. Package Dependencies

### Runtime dependencies (`dependencies` in pubspec.yaml)

| Package           | Version  | Why it's here                                                                                                                                                                                                                                                                                                             |
| ----------------- | -------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `graphql_flutter` | `^5.1.2` | Core GraphQL client. Provides `GraphQLClient`, link types (`HttpLink`, `AuthLink`, `ErrorLink`), cache, fetch policies, and the `query$X()` extension methods that codegen outputs target. Chosen over `ferry` because it has better community support and a simpler learning curve for most team sizes.                  |
| `hive_flutter`    | `^1.1.0` | In-process key-value store. Included for future persistent cache — swap `GraphQLCache()` to `GraphQLCache(store: HiveStore())` after `await Hive.initFlutter()` to give the app offline reads for free. Not yet wired up but the dep is present so adding it later is a one-liner.                                        |
| `flutter_bloc`    | `^8.1.6` | State management. Provides `Cubit` (a simplified BLoC with no events, just method calls) and `BlocProvider` / `BlocBuilder` widgets. Chosen because it enforces unidirectional data flow: UI calls cubit methods → cubit calls repository → repository returns `Result` → cubit emits new state → `BlocBuilder` rebuilds. |
| `equatable`       | `^2.0.5` | Value-equality for state classes without writing `==` and `hashCode` by hand. Required by `flutter_bloc` best practices — without it, two `CountryLoaded` instances with the same data would be treated as different states and trigger unnecessary rebuilds.                                                             |
| `cupertino_icons` | `^1.0.8` | Apple-style icon set. Bundled with all new Flutter projects.                                                                                                                                                                                                                                                              |

### Dev dependencies (`dev_dependencies` in pubspec.yaml)

| Package           | Version    | Why it's here                                                                                                                                                                                                                                                                                                                                              |
| ----------------- | ---------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `build_runner`    | `^2.4.6`   | Dart's code generation runner. Reads `build.yaml`, discovers builders, and writes `.dart` files alongside your source. Run once with `dart run build_runner build --delete-conflicting-outputs`, or keep `watch` running during development.                                                                                                               |
| `graphql_codegen` | `^0.13.11` | The builder that reads `schema.graphql` + `*.graphql` query files and generates fully-typed Dart classes. Turns every query into: a `Variables$Query$X` input class, a `Query$X` result class, and an extension method `client.query$X(Options$Query$X(...))` on `GraphQLClient`. Schema drift becomes a compile-time error instead of a runtime surprise. |
| `flutter_lints`   | `^6.0.0`   | Recommended lint ruleset for Flutter projects.                                                                                                                                                                                                                                                                                                             |
| `flutter_test`    | SDK        | Flutter's test framework.                                                                                                                                                                                                                                                                                                                                  |

---

## 2. Folder Structure

```
graphql_pro/
├── build.yaml                          ← codegen configuration (project root)
├── pubspec.yaml                        ← dependency manifest
├── analysis_options.yaml               ← lint rules; excludes generated files
└── lib/
    ├── main.dart                       ← app entry point + dependency wiring
    ├── core/                           ← shared infrastructure, no business logic
    │   ├── result.dart                 ← Result<T,F> type + Failure hierarchy
    │   └── graphql/
    │       ├── schema.graphql          ← committed schema (codegen input)
    │       ├── schema.graphql.dart     ← ⚡ generated — do not edit
    │       ├── auth_link.dart          ← TokenStorage interface + AuthLink builder
    │       ├── error_link.dart         ← ErrorLink builder (auth refresh hook)
    │       └── client.dart             ← GraphQLClient factory
    └── features/
        └── country/                    ← one folder per product feature
            ├── graphql/
            │   ├── queries.graphql     ← raw GraphQL queries (codegen input)
            │   └── queries.graphql.dart← ⚡ generated — do not edit
            ├── data/
            │   ├── country_model.dart  ← domain model (plain Dart, no GraphQL)
            │   └── country_repository.dart ← calls client, returns Result
            └── presentation/
                ├── country_state.dart  ← sealed state variants
                ├── country_cubit.dart  ← state logic, calls repository
                └── country_page.dart  ← Flutter UI, reads cubit
```

### Why this folder structure?

**`core/` vs `features/`**

`core/` holds cross-cutting infrastructure that every feature depends on but that carries no business logic itself: the GraphQL client, the result type, auth utilities. Features never import from each other — they only import from `core/`. This means you can add, remove, or rewrite a feature without touching anything else.

**`features/<name>/graphql/data/presentation/` layers**

Each feature is split into three layers, each with a single responsibility:

| Layer           | Knows about                  | Does NOT know about   |
| --------------- | ---------------------------- | --------------------- |
| `graphql/`      | GraphQL schema, query files  | Dart business logic   |
| `data/`         | Domain models, repository    | Flutter widgets, BLoC |
| `presentation/` | Flutter widgets, cubit/state | GraphQL, HTTP         |

This layering means you can swap the GraphQL client for a REST client without touching any widget, and you can redesign the UI without touching any data code.

**Why `.graphql` files live inside `lib/`**

`build_runner` only scans `lib/` by default. Placing `.graphql` files anywhere outside `lib/` means the builder silently ignores them and generates nothing.

---

## 3. File-by-File Reference

---

### Root config

#### `build.yaml`

```yaml
targets:
  $default:
    builders:
      graphql_codegen:
        options:
          schema: lib/core/graphql/schema.graphql
          clients:
            - graphql_flutter
          naming:
            enumValueCase: CONSTANT_CASE
```

**What it does:** Configures the `graphql_codegen` builder that `build_runner` invokes.

- `schema` — path to the committed schema file. The builder validates all `.graphql` query files against this schema.
- `clients: [graphql_flutter]` — tells the generator to emit `graphql_flutter`-compatible extension methods (`client.query$X()`). Without this, you'd get only plain Dart classes with no client integration.
- `naming.enumValueCase: CONSTANT_CASE` — generated enum values use `SCREAMING_SNAKE_CASE` to match GraphQL convention.

**Used by:** `dart run build_runner build --delete-conflicting-outputs`

---

#### `analysis_options.yaml` (modified section)

```yaml
analyzer:
  exclude:
    - lib/**/*.graphql.dart
```

**What it does:** Suppresses lint warnings on generated `*.graphql.dart` files. Generated code does not follow Dart style conventions (variable names like `$__typename`, missing `@override` annotations, etc.) and those 80+ warnings are not actionable. Excluding the pattern keeps `flutter analyze` output clean so real issues are not buried.

---

### `lib/main.dart`

**Purpose:** App entry point and composition root — the only place where concrete dependencies are constructed and wired together.

```
main()
  └── constructs InMemoryTokenStorage
  └── constructs GraphQLClient  (via createClient)
  └── constructs CountryRepository
  └── passes CountryRepository into MyApp

MyApp.build()
  └── BlocProvider → creates CountryCubit(repository)
  └── CountryPage
```

**Why compose here and not inside each class?**
If `CountryPage` constructed its own `CountryCubit`, and `CountryCubit` constructed its own `CountryRepository`, the whole tree would be tightly coupled and untestable. By passing dependencies in from the top, you can swap any layer in tests without changing production code.

**Packages used:** `flutter`, `flutter_bloc`

---

### `lib/core/result.dart`

```dart
sealed class Result<T, F> { ... }
final class Ok<T, F>  extends Result<T, F> { final T value; }
final class Err<T, F> extends Result<T, F> { final F failure; }

sealed class Failure { final String message; }
final class NetworkFailure  extends Failure { ... }
final class GraphQLFailure  extends Failure { ... }
final class UnknownFailure  extends Failure { ... }
```

**Purpose:** A typed error-handling alternative to throwing exceptions.

**Why `Result` instead of exceptions?**
Exceptions are invisible in function signatures — a caller has no compile-time indication that a function can fail. `Result<Country, Failure>` makes failure explicit: the caller _must_ handle both `Ok` and `Err` cases or the compiler warns. This is especially valuable at repository boundaries where network errors, GraphQL errors, and null data all need different UI treatment.

**Why `sealed` classes?**
Dart's `sealed` keyword combined with `switch` expressions gives exhaustiveness checking. If you add a new `Failure` subtype (e.g. `AuthFailure`) and forget to handle it somewhere, the compiler flags it.

**Packages used:** none (pure Dart)

---

### `lib/core/graphql/schema.graphql`

```graphql
type Query {
  country(code: ID!): Country
  countries: [Country!]!
  continent(code: ID!): Continent
  continents: [Continent!]!
}
type Country { code, name, emoji, capital, currency, continent }
type Continent { code, name, countries }
```

**Purpose:** The committed copy of the GraphQL schema. This is the source of truth that `graphql_codegen` validates all query files against.

**Why commit a schema file instead of using introspection at build time?**

- Introspection requires a running server at build time — breaks offline builds and CI.
- A committed file acts as a contract: if the server changes its schema, you pull the new file, run codegen, and compilation failures tell you exactly which queries broke.
- Recommended practice: pull it with `npx graphql-inspector introspect <url>` and commit the result.

**This file targets:** `https://countries.trevorblades.com/graphql` (public demo API, no auth needed)

---

### `lib/core/graphql/auth_link.dart`

```dart
abstract class TokenStorage {
  Future<String?> read();
}

class InMemoryTokenStorage implements TokenStorage {
  Future<String?> read() async => null;   // returns null → no header added
}

AuthLink buildAuthLink(TokenStorage tokens) { ... }
```

**Purpose:** Two things in one file:

1. **`TokenStorage` interface** — decouples the auth link from any specific storage mechanism. Swap `InMemoryTokenStorage` for a `FlutterSecureStorageTokenStorage` (backed by `flutter_secure_storage`) to persist tokens across app restarts without changing any other file.

2. **`buildAuthLink`** — wraps the `graphql_flutter` `AuthLink`. When `TokenStorage.read()` returns `null`, `AuthLink` skips the `Authorization` header entirely, so the public Countries demo API (which requires no auth) works without any special casing.

**Packages used:** `graphql_flutter` (for `AuthLink`)

---

### `lib/core/graphql/error_link.dart`

```dart
ErrorLink buildErrorLink() {
  return ErrorLink(onException: _handleException);
}

Stream<Response>? _handleException(Request, NextLink, LinkException) {
  // TODO: token refresh + retry
  return null;   // returning null propagates the exception unchanged
}
```

**Purpose:** Intercepts link-level exceptions (network errors, server errors) before they reach the repository. Currently a stub that propagates exceptions unchanged, but this is the correct place to add token refresh logic.

**How token refresh would work here:**

1. Inspect the exception for `UNAUTHENTICATED` in `graphQLErrors[].extensions.code`.
2. Call your token refresh endpoint.
3. Store the new token via `TokenStorage`.
4. Re-execute the original `request` using `forward(request)` — `graphql_flutter` will retry with the new token.

Doing this in the link layer means _no UI code_ ever sees a 401. The retry is transparent.

**Packages used:** `graphql_flutter` (for `ErrorLink`, `Request`, `NextLink`, `LinkException`, `Response`)

---

### `lib/core/graphql/client.dart`

```dart
GraphQLClient createClient({required TokenStorage tokens}) {
  final httpLink  = HttpLink('https://countries.trevorblades.com/graphql');
  final authLink  = buildAuthLink(tokens);
  final errorLink = buildErrorLink();

  return GraphQLClient(
    link: authLink.concat(errorLink.concat(httpLink)),
    cache: GraphQLCache(),
    defaultPolicies: DefaultPolicies(
      query: Policies(fetch: FetchPolicy.cacheAndNetwork),
    ),
  );
}
```

**Purpose:** Assembles the link chain and returns a configured `GraphQLClient`.

**Link chain order — `auth → error → http`**

This order matters:

- `auth` runs first and injects the `Authorization` header into every outgoing request.
- `error` runs second and catches exceptions from downstream links (including the HTTP link), so it can intercept auth failures.
- `http` runs last and actually sends the request over the network.

If you put `error` before `auth`, auth failures would not be catchable by the error link.

**`FetchPolicy.cacheAndNetwork`**

The default fetch policy for queries. On first load, returns the cached value immediately (fast UI), then fires the network request and updates the cache with fresh data. Good default for data that changes occasionally. Override per-query for things like checkout flows that must be `networkOnly`.

**`GraphQLCache()`**

Uses the default in-memory `InMemoryStore`. To persist the cache across app restarts, initialize Hive first and pass `GraphQLCache(store: HiveStore())` instead.

**Packages used:** `graphql_flutter`

---

### `lib/features/country/graphql/queries.graphql`

```graphql
query GetCountry($code: ID!)   { country(code: $code) { ... } }
query GetCountries             { countries { ... } }
query GetContinent($code: ID!) { continent(code: $code) { ... } }
query GetContinents            { continents { ... } }
```

**Purpose:** The raw GraphQL queries for the country feature. These are not Dart files — they are GraphQL documents that `graphql_codegen` reads at build time and turns into typed Dart code.

**Why write queries as `.graphql` files instead of inline strings?**

- IDE syntax highlighting and schema validation on the `.graphql` files themselves.
- Codegen validates every query against the schema — a typo in a field name is a build error, not a runtime crash.
- Queries are version-controlled separately from business logic — easier to review schema changes in PRs.

**Generated output (do not edit):** `queries.graphql.dart` in the same folder.

---

### `lib/features/country/data/country_model.dart`

```dart
class Country {
  final String code, name, emoji;
  final String? capital, currency;

  factory Country.fromGql(Query$GetCountry$country g) { ... }
}
```

**Purpose:** The domain model for a country. This is a plain Dart class that the rest of the app uses — it has no dependency on `graphql_flutter`, no `fromJson`, no generated code (except in the `fromGql` factory).

**Why have a separate domain model instead of using the generated type directly?**

The generated `Query$GetCountry$country` class is tightly coupled to one specific query's shape. If you later write a `GetCountries` query that returns slightly different fields, you'd get a different generated type (`Query$GetCountries$countries`). Your cubit and page would have to know about both. A single domain `Country` model is the stable contract that both generated types map into — the rest of the app never changes when queries change.

**Packages used:** none (imports the generated file only for the `fromGql` factory)

---

### `lib/features/country/data/country_repository.dart`

```dart
class CountryRepository {
  Future<Result<Country, Failure>> getCountry(String code) async {
    final result = await _client.query$GetCountry(...);

    if (result.hasException) { ... return Err(NetworkFailure | GraphQLFailure); }
    if (result.parsedData?.country == null) { return Err(GraphQLFailure(...)); }

    return Ok(Country.fromGql(result.parsedData!.country));
  }
}
```

**Purpose:** The boundary between the GraphQL layer and the rest of the app. It:

1. Calls the generated typed extension method `_client.query$GetCountry(...)`.
2. Inspects `result.hasException` and maps `linkException` (network error) vs `graphqlErrors` (server-side errors) to appropriate `Failure` subtypes.
3. Handles the partial data case (query succeeds but `country` field is `null` — e.g. unknown country code).
4. Returns `Ok(Country)` or `Err(Failure)` — never throws.

**Why does the repository return `Result` and not throw?**

If the repository threw, the cubit would need a `try/catch`, and any uncaught exception would propagate to `FlutterError.onError`. `Result` forces explicit handling: the cubit's `switch` is exhaustive and the compiler ensures both branches are handled.

**Error categories distinguished:**

| `result.exception` field     | Maps to                                                         |
| ---------------------------- | --------------------------------------------------------------- |
| `ex.linkException != null`   | `NetworkFailure` — no connectivity, timeout, TLS error          |
| `ex.graphqlErrors` non-empty | `GraphQLFailure` — server rejected the query                    |
| `parsedData.country == null` | `GraphQLFailure('Country not found')` — valid response, no data |

**Packages used:** `graphql_flutter` (for `GraphQLClient`), `core/result.dart`

---

### `lib/features/country/presentation/country_state.dart`

```dart
sealed class CountryState extends Equatable { ... }
final class CountryInitial extends CountryState { ... }
final class CountryLoading extends CountryState { ... }
final class CountryLoaded  extends CountryState { final Country country; }
final class CountryError   extends CountryState { final String message; }
```

**Purpose:** All possible UI states for the country feature, expressed as a sealed class hierarchy.

**Why `sealed`?**
`sealed` + `switch` in `BlocBuilder` gives exhaustiveness checking — if you add a new state (e.g. `CountryRefreshing`) the compiler flags every `switch` that doesn't handle it.

**Why `Equatable`?**
`flutter_bloc` skips emitting a state if the new state is equal to the current one. Without `Equatable`, two `CountryLoaded` instances holding the same country would be treated as different (because `==` defaults to reference equality) and trigger a redundant rebuild.

**Why in a separate file (`country_state.dart`) using `part of`?**
Convention from `flutter_bloc` — keeps the cubit file focused on logic. The `part of` directive means state classes still share the same library scope and can access each other without extra imports.

**Packages used:** `equatable`, `flutter_bloc`

---

### `lib/features/country/presentation/country_cubit.dart`

```dart
class CountryCubit extends Cubit<CountryState> {
  CountryCubit(this._repository) : super(const CountryInitial());

  Future<void> fetch(String code) async {
    emit(CountryLoading());
    final result = await _repository.getCountry(code.toUpperCase());
    switch (result) {
      case Ok(:final value): emit(CountryLoaded(value));
      case Err(:final failure): emit(CountryError(failure.message));
    }
  }
}
```

**Purpose:** The state machine for the country feature. It:

1. Accepts a country code from the UI.
2. Immediately emits `CountryLoading` (spinner appears).
3. Delegates to the repository.
4. Pattern-matches on the `Result` and emits the appropriate terminal state.

**Why `Cubit` and not full `BLoC`?**
Full BLoC requires defining an `Event` sealed class in addition to a `State` class. For a simple fetch-and-display flow with one action (`fetch`), the event class adds no value — it's just indirection. Cubit is BLoC without events: the UI calls methods directly on the cubit instead of dispatching events.

**Why does the cubit not know about GraphQL?**
The cubit depends on `CountryRepository`, which returns `Result<Country, Failure>`. Neither `Country` nor `Failure` imports anything from `graphql_flutter`. This means you could replace the GraphQL backend with a REST client and the cubit would not change at all.

**Packages used:** `flutter_bloc`, `equatable` (via state file)

---

### `lib/features/country/presentation/country_page.dart`

```dart
class CountryPage extends StatefulWidget {
  // TextField (country code input)
  // ElevatedButton → context.read<CountryCubit>().fetch(code)
  // BlocBuilder<CountryCubit, CountryState> → switch on state
  //   CountryInitial → empty
  //   CountryLoading → CircularProgressIndicator
  //   CountryLoaded  → Card with flag, name, capital, currency
  //   CountryError   → red error text
}
```

**Purpose:** The UI layer. Renders input controls and reacts to state changes from the cubit.

**`StatefulWidget` vs `StatelessWidget`**
The page owns a `TextEditingController` that must be disposed in `dispose()`. That requires `State`, so `StatefulWidget` is used. The cubit state itself is held by `flutter_bloc` — the widget's own `State` only manages the text controller.

**`context.read<CountryCubit>().fetch(code)`**
`context.read` retrieves the cubit from the nearest `BlocProvider` up the tree (provided in `main.dart`) and calls `fetch`. The widget does not hold a reference to the cubit itself — it reads it from context on demand, which is the correct pattern for event handlers.

**`BlocBuilder` and the `switch` expression**
`BlocBuilder` rebuilds only when the state changes (enforced by `Equatable`). The `switch` expression on `CountryState` is exhaustive — the Dart compiler verifies that all four state variants are handled.

**Packages used:** `flutter`, `flutter_bloc`

---

### Generated files

| File                                                | Generated from                       |
| --------------------------------------------------- | ------------------------------------ |
| `lib/core/graphql/schema.graphql.dart`              | `schema.graphql`                     |
| `lib/features/country/graphql/queries.graphql.dart` | `queries.graphql` + `schema.graphql` |

**Do not edit these files.** They are overwritten every time you run `build_runner`. Any manual edit will be lost.

The generated `queries.graphql.dart` provides:

| Symbol                                                         | Type                         | Purpose                                |
| -------------------------------------------------------------- | ---------------------------- | -------------------------------------- |
| `Variables$Query$GetCountry`                                   | class                        | Typed input variables for `GetCountry` |
| `Query$GetCountry`                                             | class                        | Typed result for `GetCountry`          |
| `Query$GetCountry$country`                                     | class                        | Typed nested `country` field           |
| `query$GetCountry(Options$...)`                                | extension on `GraphQLClient` | Call the query with full type safety   |
| _(same pattern for GetCountries, GetContinent, GetContinents)_ |                              |                                        |

---

## 4. Data Flow

A full round-trip when the user taps "Look up US":

```
CountryPage
  │  user taps button
  │  context.read<CountryCubit>().fetch("US")
  ▼
CountryCubit.fetch("US")
  │  emit(CountryLoading())         ← BlocBuilder rebuilds → shows spinner
  │  await _repository.getCountry("US")
  ▼
CountryRepository.getCountry("US")
  │  _client.query$GetCountry(Variables$Query$GetCountry(code: "US"))
  ▼
GraphQLClient  (link chain)
  │  AuthLink   → injects Authorization header (null → skipped)
  │  ErrorLink  → no exception yet, passes through
  │  HttpLink   → POST https://countries.trevorblades.com/graphql
  ▼
Server returns { "data": { "country": { "code": "US", "name": "United States", ... } } }
  ▼
GraphQLClient parses response → result.parsedData.country
  ▼
CountryRepository
  │  Country.fromGql(result.parsedData!.country)
  │  return Ok(Country(...))
  ▼
CountryCubit
  │  case Ok(:final value): emit(CountryLoaded(value))
  ▼
BlocBuilder rebuilds
  └── renders Card with "🇺🇸 United States / Washington D.C. / USD"
```

---

## 5. How to Add a New Feature

**Example: adding a `Language` lookup**

1. **Add the new field to the existing `type Query` in `schema.graphql`, and add the new type:**

   ```graphql
   type Query {
     country(code: ID!): Country # existing — do not remove
     countries: [Country!]! # existing
     continent(code: ID!): Continent # existing
     continents: [Continent!]! # existing
     language(code: ID!): Language # ← add here
   }
   type Language {
     code: ID!
     name: String!
     native: String!
   }
   ```

   > **Note:** GraphQL forbids duplicate `type Query` blocks. Always extend the single existing `type Query` — never add a second one.

2. **Create `lib/features/language/graphql/queries.graphql`:**

   ```graphql
   query GetLanguage($code: ID!) {
     language(code: $code) {
       code
       name
       native
     }
   }
   ```

3. **Run codegen:**

   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Create `lib/features/language/data/language_model.dart`** — plain domain class with `fromGql` factory.

5. **Create `lib/features/language/data/language_repository.dart`** — calls `_client.query$GetLanguage(...)`, returns `Result<Language, Failure>`.

6. **Create `lib/features/language/presentation/language_state.dart`** — sealed state hierarchy.

7. **Create `lib/features/language/presentation/language_cubit.dart`** — cubit that calls the repository.

8. **Create `lib/features/language/presentation/language_page.dart`** — UI.

9. **Wire in `main.dart`** — construct `LanguageRepository(client)`, provide `BlocProvider<LanguageCubit>`.

---

## 6. TODOs / Extension Points

| Location                                | What to do                                                                                                                                     |
| --------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `error_link.dart` `_handleException`    | Inspect `UNAUTHENTICATED` in `graphqlErrors[].extensions.code`, refresh token via your auth service, retry the request with `forward(request)` |
| `auth_link.dart` `InMemoryTokenStorage` | Replace with `FlutterSecureStorageTokenStorage` backed by `flutter_secure_storage` to persist tokens across restarts                           |
| `client.dart` `GraphQLCache()`          | Swap to `GraphQLCache(store: HiveStore())` after `await Hive.initFlutter()` in `main()` for persistent offline cache                           |
| `client.dart` link chain                | Add `WebSocketLink` + `Link.split((req) => req.isSubscription, wsLink, httpChain)` to support GraphQL subscriptions                            |
| `country_repository.dart`               | Add `getCountries()`, `getContinent(code)`, `getContinents()` methods using the already-generated typed extensions                             |
| `pubspec.yaml`                          | Add `flutter_secure_storage` when implementing real token storage                                                                              |
