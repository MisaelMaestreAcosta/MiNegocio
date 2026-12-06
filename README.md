# MiNegocio

Local-first commercial and financial management desktop application built with **Flutter**, **Riverpod**, **GoRouter**, and **Drift (SQLite)**.

## Architecture

- **Presentation (`lib/app`, `lib/features/*/presentation`)**: Minimalist desktop UI aligned with the Figma prototype, with Spanish user-facing localization (`lib/l10n/app_es.arb`).
- **Domain (`lib/core/money`, `lib/features/*/domain`)**: Pure Dart business rules (`RN01`–`RN08`), exact COP4 scaled-integer monetary arithmetic, and unit profitability calculations.
- **Persistence (`lib/core/database`)**: Local SQLite via Drift configured with `WAL`, `synchronous = FULL`, and `foreign_keys = ON`, plus isolated production and practice databases.

## Development Commands

```powershell
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter run -d windows
```
