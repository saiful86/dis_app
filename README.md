# DIS Mobile

Mobile client for the **Disability Information System (DIS)** — a Flutter application supporting the registration, medical verification, recommendation, approval, and issuance of identity records for Persons with Disabilities (PWD).

Application identifier: `bd.gov.dis.dis_mobile`

---

## Overview

DIS Mobile digitises the end-to-end PWD registration lifecycle across several distinct user roles. A registration record progresses through the following stages:

| Stage | Responsible role | Description |
| --- | --- | --- |
| Submission | Applicant / office staff | Capture of the multi-section PWD registration form, either as an online (public) or office-entered submission |
| Medical verification | Registered medical practitioner | Review and completion of the disability assessment sections, secured by one-time password (OTP) authentication |
| Recommendation | Office user | Assessment of verified records and recommendation for approval |
| Forwarding | Office user | Referral of online submissions to the responsible Social Services Officer (SSO) |
| Approval | Office user | Final approval of the record |
| Issuance | Office user | Generation and printing of the PWD identity card |

### Principal capabilities

- Multi-section PWD registration form with separate submission, edit, and post-issuance edit workflows
- Doctor verification workflow with OTP-based authentication
- Recommendation, forwarding, and approval queues for office users
- Record lookup by DIS identifier or National ID (NID)
- Identity card generation and printing via PDF rendering
- Office user dashboard, profile management, and profile photograph upload
- Directory of office addresses and contact details
- Aggregate disability statistics presented on the home screen
- In-app update notification driven by a server-provided version endpoint
- Continuous network connectivity monitoring with user-facing notification

### Localisation

The interface presents content in both Bengali and English. Bengali typography is supported through bundled SolaimanLipi, Noto Sans Bengali, and Hind Siliguri font families.

---

## Technology stack

| Concern | Implementation |
| --- | --- |
| Framework | Flutter 3.44.9 / Dart 3.12 |
| Architecture | Layered (presentation / domain / data) with MVVM presentation |
| State management | `provider` (`ChangeNotifier`) with `rxdart` streams |
| Dependency injection | `provider` — `MultiProvider` and `ProxyProvider` composition |
| Networking | `retrofit` over `dio` |
| Serialisation | `json_serializable` / `json_annotation` |
| Local persistence | `shared_preferences` |
| Document generation | `pdf`, `printing`, `barcode` |
| Media capture | `image_picker`, `image_cropper` |

---

## Prerequisites

| Requirement | Version |
| --- | --- |
| Flutter SDK | 3.44.9 or later (stable channel) |
| Dart SDK | 3.12 or later (bundled with Flutter) |
| Java Development Kit | 17 |
| Android SDK Platform | API 37 (`android-37.0`) |
| Android build tooling | Gradle 9.1.0, Android Gradle Plugin 9.0.1, Kotlin 2.3.20 |
| Xcode | Required for iOS builds (macOS only) |

Android build parameters: `compileSdk 37`, `minSdk 24`, `targetSdk 36`. The iOS deployment target is 13.0.

---

## Getting started

### 1. Install dependencies

```bash
flutter pub get
```

### 2. Configure machine-specific paths

The file `android/local.properties` is excluded from version control and must be present before an Android build can succeed. It resolves the Flutter and Android SDK locations for Gradle:

```properties
sdk.dir=C:\\Path\\To\\Android\\Sdk
flutter.sdk=C:\\Path\\To\\flutter
```

In addition, `android/gradle.properties` pins the JDK through an absolute path:

```properties
org.gradle.java.home=C:/Path/To/jdk-17
```

Both values are environment-specific. Incorrect paths in either file are the most frequent cause of Gradle configuration failures and should be verified before investigating the build scripts themselves.

### 3. Run the application

```bash
flutter run
```

---

## Build

```bash
# Android application package
flutter build apk --release

# Android App Bundle for Play Console distribution
flutter build appbundle --release

# iOS (macOS host required)
flutter build ios --release
```

Release signing is resolved from `android/key.properties`, which is excluded from version control. In its absence the release variant will not sign successfully.

---

## Code generation

Retrofit service definitions and JSON serialisation logic are generated. Regenerate after modifying any type annotated with `@RestApi` or `@JsonSerializable`, or any file declaring a `part '*.g.dart'` directive:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Generated sources are committed to the repository.

---

## Localisation workflow

Localised strings are maintained in ARB format under `lib/l10n/` and consumed through the generated `S` delegate:

```dart
S.of(context).appName
```

Generation is performed by the **Flutter Intl** IDE plugin, enabled via the `flutter_intl` section of `pubspec.yaml`. There is no command-line generation step; both the ARB sources and the generated output in `lib/generated/` are committed.

---

## Project structure

```
lib/
├── app/                 Presentation layer
│   ├── base/            Base page, base widget, and base view-model abstractions
│   ├── feature/         Feature modules (view / mobile view / view-model triads)
│   ├── routes/          Route constants and route generation
│   ├── provider/        Cross-feature shared state
│   ├── widgets/         Reusable UI components
│   ├── theme/           Theme definitions
│   └── helpers/         Validation, formatting, connectivity, and preferences utilities
├── domain/              Business layer — use cases, repository interfaces, domain models
├── data/                Data layer — API service, DTOs, repository implementations, data sources
├── generated/           Generated localisation sources
└── l10n/                ARB localisation resources
```

### Architectural summary

Dependencies are directed inward toward the domain layer. The domain layer defines repository interfaces and use cases and contains no Flutter dependencies; the data layer supplies the corresponding implementations.

A request follows the path:

```
View → ViewModel → UseCase → Repository (interface)
                               → RepositoryImpl → RemoteDataSource → ApiService
```

Network transfer objects are confined to the data layer and converted to domain models through a `transform()` implementation on each response type. Repository implementations translate both successful responses and exceptions into a `Resource<T>` result carrying a status and message, so use cases return outcomes rather than raising exceptions.

Presentation follows MVVM. View-models publish results as `rxdart` streams typed as dedicated state classes; views subscribe to these streams and derive navigation and messaging from them, while `notifyListeners()` is reserved for simple form and interface properties. Each screen receives its own view-model instance.

Detailed architectural guidance is maintained in [CLAUDE.md](CLAUDE.md).

---

## Configuration

The API base address and static request headers are defined in the `ApiService` factory at `lib/data/network/api_service.dart`. The project does not currently implement build flavours or environment-specific configuration; changing the target environment requires editing this file directly.

---

## Current status

The project toolchain and dependency set have been upgraded from their original Dart 2.12-era constraints to the versions documented above, and the Dart sources have been migrated to the Dart 3 language specification. The application compiles and packages successfully; a debug Android build has been verified end to end.

Static analysis reports no errors. A substantial number of pre-existing warnings and informational messages remain — predominantly unused imports and redundant null-aware operators — which do not affect compilation and are candidates for a separate clean-up pass.

One deprecation warning is emitted during Android builds: the project applies the Kotlin Gradle Plugin explicitly rather than using Flutter's built-in Kotlin support. Flutter intends to make this configuration a build failure in a future release, and migration will be required before a subsequent Flutter upgrade.

---

## Distribution

This project is marked `publish_to: "none"` and is not published to pub.dev. Distribution is managed independently of the Dart package ecosystem.
