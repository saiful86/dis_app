# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

`dis_mobile` — Flutter app for DIS (Disability Information System, Bangladesh govt: `bd.gov.dis.dis_mobile`). Android/iOS only. UI is Bengali/English with bundled Bengali fonts.

## Commands

```bash
flutter pub get
flutter run
flutter analyze
flutter build apk --release
```

Regenerate code after touching any `@RestApi`, `@JsonSerializable`, or `part '*.g.dart'` file (51 generated files are committed):

```bash
dart run build_runner build --delete-conflicting-outputs
```

There is **no `test/` directory** — `flutter test` currently runs nothing, though `flutter_test` is declared. If you add tests, a single one runs via `flutter test test/foo_test.dart --plain-name "case name"`.

Localization uses the **Flutter Intl IDE plugin** (`flutter_intl: enabled: true` in pubspec), not a CLI step. It generates `lib/generated/l10n.dart` from `lib/l10n/intl_*.arb`; both are committed. Access strings via `S.of(context)`.

## Toolchain

Flutter 3.44.9 / Dart 3.12. Android: Gradle 9.1.0, AGP 9.0.1, Kotlin 2.3.20, JDK 17, compileSdk 37, minSdk 24, targetSdk 36. iOS deployment target 13.0.

`android/gradle.properties` pins `org.gradle.java.home` to an absolute JDK path, and `android/local.properties` (gitignored) holds machine-specific `flutter.sdk` and `sdk.dir`. Both are per-machine and are a common cause of "works on my machine" build failures — check them first when Gradle fails before suspecting the build scripts.

`compileSdk 37` requires AGP 9; the platform ships as `android-37.0` under the new minor-versioned SDK layout, which AGP 8.x cannot resolve. Do not downgrade AGP without also lowering `compileSdk` and `permission_handler`.

## Architecture

Three layers under `lib/`, with dependencies pointing inward to `domain`:

- **`data/`** — Retrofit `ApiService`, DTOs, repository implementations, data sources
- **`domain/`** — use cases, repository *interfaces*, domain models. No Flutter imports.
- **`app/`** — views, view models, routes, theme, widgets

### Dependency injection

Plain `provider`, no service locator. `main.dart` composes three exported lists into one `MultiProvider`:

```dart
MultiProvider(providers: [...dataProviders, ...domainProviders, ...appProviders])
```

Each layer owns a `di/providers.dart`. `data` builds `ApiService` → data sources → repository impls via chained `ProxyProvider`; `domain` builds use cases from repository interfaces. **A new use case or repository must be registered in the relevant `di/providers.dart` or it will fail at runtime**, since view models resolve collaborators with untyped `Provider.of(context)`.

### Request flow

```
View → VM → UseCase → Repository (interface)
                        → RepositoryImpl → RemoteDataSource → ApiService (Retrofit/Dio)
```

Two model boundaries are crossed on the way back:

- Network DTOs live in `data/network/entity/` and `data/network/response/`. A `*Response` extends `BaseTransformer` and implements `transform()`, which maps entities to **domain models** (`domain/model/`). Repository impls call `response.transform()` — entities never escape the data layer.
- `RepositoryImpl` catches exceptions and wraps everything in `Resource<T>` (`domain/utils/resource.dart`) carrying `Status.SUCCESS`/`ERROR` plus a `StatusCode`. Use cases return `Resource<T>`; they do not throw.

`ApiService` (`data/network/api_service.dart`) hardcodes the base URL and static `Authorization`/`X-ApiKey` headers in its factory — there is no environment/flavor configuration.

### MVVM and the page base classes

`BaseVM extends ChangeNotifier` holds a `busy` flag and an rxdart `CompositeSubscription` (`addCompositeDisposable`) drained on dispose.

View models expose results as **rxdart `PublishSubject` streams** typed as `*State` classes in `data/state/` (which extend `BaseState<T>` with `isSuccess`/`message`/`data`/`actionType`) — not as plain notifier fields. Views subscribe in `onModelReady` and drive navigation and snackbars from there, while `notifyListeners()` is reserved for simple form/UI properties.

A screen is a triad, e.g. `feature/signin/`:

- `signin_view.dart` — `extends BasePage<SignInVM>`, state `extends BaseStatefulPage`. Overrides `initViewModel()` (constructs the VM from `Provider.of`), `onModelReady()` (stream subscriptions), `buildAppbar()`, and `buildMobilePortrait()`/`buildMobileLandscape()`.
- `signin_mobile_view.dart` — the actual layout widget
- `signin_vm.dart` — the view model

`BasePage` supplies the `Scaffold` and an `OrientationLayoutBuilder`; subclasses never build their own `Scaffold`. `BaseWidget<T>` wraps the VM in `ChangeNotifierProvider.value` + `Consumer`. Each page gets its own VM instance — deliberately not singletons.

Routes are string constants in `app/routes/route_paths.dart`, switched in `app/routes/router.dart`. Adding a screen means touching both.

Multi-step PWD forms (`pwdform`, `pwdformedit`, `doctorverify`, `recordrecommend`) repeat a per-section `sectionN_view/_mobile_view/_vmdata_vm` structure and share cross-section state through `app/provider/form_data_provider.dart`. These four flows are near-parallel variants — a change to one usually needs mirroring in the others.

## Known warnings

`flutter build` emits a deprecation warning: the app applies the Kotlin Gradle Plugin explicitly (`id "kotlin-android"` in `android/app/build.gradle`, with `android.builtInKotlin=false` in `gradle.properties`). Flutter intends to make this a build failure in a future release; migrating to built-in Kotlin is the documented fix. This is not yet urgent but will become so on a later Flutter upgrade.

`flutter analyze` reports roughly 1,500 warnings and infos — largely unused imports and dead null-aware operators — but **zero errors**. Treat a non-zero error count as a regression; the warning count is pre-existing noise.
