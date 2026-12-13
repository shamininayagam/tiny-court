# ⚖️ Tiny Court

A playful, cross-platform virtual courtroom application built with Flutter, where users submit everyday petty disagreements and receive comedic verdicts from Judge Barnaby.

---

## 📌 Overview

- **What is this project?**  
  `tiny_court` is a native Flutter application featuring a warm, vintage courtroom aesthetic, a custom cartoon mascot (**Judge Barnaby**), a multi-step case filing flow, an interactive courtroom trial simulation, and local persistence.
- **What problem does it solve?**  
  It turns trivial, everyday disputes (like stolen pizza slices or late friends) into lighthearted, structured "trials" with dramatic verdict stamps and silly punishments.
- **Why did you build it?**  
  Built as a structured Flutter project exploring Riverpod state management, type-safe `go_router` navigation, `built_value` immutable models, rule-based verdict generation, and a cohesive design-system token architecture.

---

## ✨ Features

- **Home & Quick-Start Hub (`HomeTab`)**: Judge Barnaby greeting banner, primary **"Start a New Case"** CTA, curated **"Cases Worth Bringing to Court"** dispute templates, and **"Recently in Court"** history preview.
- **Case Docket & History (`MyCasesTab`)**: Searchable case archive with segmented status filters (**All**, **Submitted**, **Decided**), category badges, and an illustrated empty state.
- **3-Step Case Filing Studio (`CreateCaseScreen` & `ReviewCaseScreen`)**: Step-by-step dispute creation with category selection (`Food`, `Friendship`, `Relationships`, `Work`, `Random`), Plaintiff & Defendant argument cards, and an official parchment docket review screen with a **[VS]** duel badge.
- **Interactive Courtroom Trial (`CourtroomScreen`)**: Wood-paneled courtroom stage with Judge Barnaby at the bench, **"IN SESSION"** indicator, live speech dialogue bubbles, and interactive gavel taps to advance through trial stages.
- **Dramatic Verdict Reveal (`VerdictDetailsScreen` & `CaseDetailsScreen`)**: Celebratory sunglasses Judge Barnaby, **"THE COURT HAS DECIDED!"** ribbon banner, animated rubber verdict stamps (`GUILTY`, `NOT GUILTY`, etc.), assigned comedic punishment, judicial statement, and verdict sharing.
- **Profile & Settings (`ProfileTab` & `SettingsTab`)**: **Little Litigator** laurel-framed profile with win/loss stats, Justice Level XP bar, courtroom achievement medals, sound/haptics/notification toggles, and appearance theme controls.

---

## 🛠️ Tech Stack

- **Language:** Dart (`^3.13.4`)
- **Framework:** Flutter (`stable`)
- **Local Persistence:** `shared_preferences` (`^2.5.6`)
- **Tools & Libraries:**
  - `flutter_riverpod` (`^3.5.0`) & `riverpod_annotation` (`^4.0.8`) — State management
  - `go_router` (`^18.1.3`) & `go_router_builder` (`^4.1.1`) — Type-safe declarative & shell navigation
  - `built_value` (`^8.10.1`) & `built_collection` (`^5.1.1`) — Immutable domain models & serialization
  - `share_plus` (`^13.3.1`) — Native verdict sharing
  - `intl` (`^0.20.2`) — Localization & string management (`en` / `ar`)
  - `flutter_lints` (`^6.0.0`) — Static lint rules

---

## 🏗️ Project Structure

```text
tiny_court/
├── assets/
│   └── images/                              # Judge Barnaby mascot & courtroom artwork
├── pubspec.yaml
├── README.md
├── test/
│   └── unit/                                # Unit & widget tests (37 tests)
└── lib/
    ├── app.dart                             # MaterialApp.router with Warm Cream & Dark themes
    ├── main.dart                            # App entry point & Riverpod ProviderScope
    ├── core/
    │   ├── engine/
    │   │   ├── rule_based_verdict_engine.dart # Deterministic comedic verdict & punishment engine
    │   │   ├── verdict_catalog.dart         # Curated statements & punishments
    │   │   └── verdict_engine.dart          # Verdict engine interface
    │   └── services/
    │       ├── case_service.dart            # Case CRUD & template contract
    │       ├── settings_service.dart        # Preferences contract
    │       └── verdict_service.dart         # Verdict generation & lookup contract
    ├── data/
    │   ├── repository.dart                  # Central AppRepository wiring services & storage
    │   ├── fixtures/
    │   │   └── suggested_cases_fixture.dart # Pre-built silly dispute templates
    │   ├── services/                        # Concrete service implementations
    │   └── storage/
    │       └── app_storage.dart             # SharedPreferences persistence wrapper
    ├── model/
    │   ├── case.dart                        # BuiltValue Case model
    │   ├── verdict.dart                     # BuiltValue Verdict model
    │   ├── suggested_case.dart              # Curated template model
    │   ├── app_settings.dart                # User preferences model
    │   ├── enums/                           # CaseCategory, CaseStatus, VerdictType
    │   └── states/                          # CaseDraftState, CaseHistoryState, CourtroomState
    ├── ui/
    │   └── tokens/
    │       ├── app_colors.dart              # Warm Cream (#F7F1E5), Burgundy (#702D38), Gold (#D4AE68)
    │       ├── app_radius.dart              # Corner radius tokens
    │       ├── app_spacing.dart             # Spacing & gutter tokens
    │       └── app_typography.dart          # Typography scale & serif headings
    ├── view_model/
    │   ├── case_creation/
    │   │   └── case_draft_view_model.dart   # Multi-step case drafting state
    │   ├── case_history/
    │   │   └── case_history_view_model.dart # Search & status filtering state
    │   └── courtroom/
    │       └── courtroom_view_model.dart    # Trial stage progression & deliberation state
    └── views/
        ├── cases/                           # MyCasesTab, CreateCaseScreen, ReviewCaseScreen, CaseDetailsScreen
        ├── courtroom/                       # CourtroomScreen
        ├── home/                            # HomeTab
        ├── navigation/                      # app_router.dart, app_routes.dart, MainNavigationScreen
        ├── profile/                         # ProfileTab
        ├── settings/                        # SettingsTab
        ├── verdict/                         # VerdictDetailsScreen
        └── widgets/ds/                      # JudgeMascotView, AppButton, ParchmentCard, VerdictStamp, etc.
```

---

## ⚙️ Installation & Setup

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart `^3.13.4` / Flutter `stable`)
- Chrome, Xcode (macOS/iOS), or Android Studio (Android) depending on target platform

### Clone the Repository
```bash
git clone <repository-url>
cd tiny_court
```

### Install Dependencies
```bash
flutter pub get
```

### Run the Project
```bash
# Chrome (Web)
flutter run -d chrome

# macOS Desktop
flutter run -d macos

# iOS Simulator
open -a Simulator && flutter run -d ios

# Android Emulator / Device
flutter run -d android
```

---

## 💻 Usage

1. **Browse or Pick a Template:** Open the **Home** tab to pick a curated dispute under **Cases Worth Bringing to Court**, or tap **Start a New Case** to file your own.
2. **File Your Case:** Enter a title, choose a category (`Food`, `Friendship`, `Relationships`, `Work`, `Random`), describe the dispute, and fill in both the **Plaintiff** and **Defendant** arguments.
3. **Review the Docket:** Inspect the official parchment summary in `ReviewCaseScreen`, edit any details if needed, and tap **Submit to Court**.
4. **Hold Trial:** Progress through Judge Barnaby's courtroom stages by tapping the gavel (or skip straight to the verdict).
5. **View & Share Verdict:** Reveal the stamped verdict (`GUILTY`, `NOT GUILTY`, etc.) and comedic punishment, then share the decree or revisit it anytime in **My Cases**.
6. **Track Progress & Customize:** View your **Little Litigator** stats and Justice Level in **Profile**, or toggle sound, haptics, and theme preferences in **Settings**.

---

## 🔌 External APIs Consumed

This is a **100% offline, client-side application** — no external REST APIs or custom backend servers are required for core gameplay. Verdicts, statements, and punishments are generated locally by `RuleBasedVerdictEngine` (`lib/core/engine/rule_based_verdict_engine.dart`), and all cases and settings are persisted locally via `SharedPreferences`.

---

## 🧪 Testing & Verification

Static analysis and the unit/widget test suite pass cleanly across the project:

```bash
dart analyze lib/ test/unit/
# 0 errors, 0 warnings

flutter test test/unit/
# All 37 tests passed!
```

---

## 📚 What I Learned

- **Consistent Design-System Tokens:** Centralizing colors (`Warm Cream #F7F1E5`, `Burgundy #702D38`, `Antique Gold #D4AE68`), spacing, and typography tokens in `lib/ui/tokens/` keeps all 9 screens visually cohesive.
- **Mascot Consistency Across States:** Mapping `JudgeExpression` states to dedicated Judge Barnaby illustrations (`barnaby_home.png`, `barnaby_courtroom.png`, `barnaby_verdict.png`, `barnaby_reading.png`, `barnaby_profile.png`) with safe fallback widgets keeps both the UI polished and widget tests reliable.
- **Clean Separation of Presentation & Logic:** Keeping `RuleBasedVerdictEngine`, `CaseService`, and Riverpod ViewModels decoupled from the UI allows full visual overhauls without breaking business logic or routing.
- **Type-Safe Routing:** Using `go_router_builder` (`app_routes.dart`) ensures compile-time safety when navigating between tabs and passing case IDs through the trial flow.

---

## 🔮 Future Improvements

- Add end-to-end integration tests covering the full Home → Create → Review → Courtroom → Verdict flow.
- Support custom photo/evidence uploads attached to Plaintiff and Defendant arguments.
- Add sound effects and richer haptic feedback synchronized with the gavel strike and verdict stamp animations.
