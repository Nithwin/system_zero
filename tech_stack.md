# Mobile System Architecture & Tech Stack: System Zero (Solo Leveling Recovery App)

## Executive Summary
This document defines the production-ready mobile architecture and technology selection for **System Zero**—a native mobile application built with **Flutter** for iOS and Android. Inspired by *Solo Leveling* and top recovery apps (*Seed*, *No Nut*, *Lost in Me*), System Zero transforms multi-addiction recovery into a high-stakes RPG experience. It features an exhaustive onboarding assessment, real-time gamification, opportunity cost calculation, and dual-AI intelligence within a sleek cyberpunk HUD.

---

## 1. Open Source Distribution Strategy
Since **System Zero** is fully open-source, we adopt a **Multi-Channel Automated Release Strategy** powered by GitHub Actions CI/CD:

1. **GitHub Releases (Primary Source of Truth & Power Users)**:
   - Automated builds attach universal APKs, split ABI APKs, and desktop builds directly to tagged releases.
   - 100% transparent, free from store fees or censorship.
2. **F-Droid (Privacy & Open Source Community)**:
   - Optimized build flavor stripping any proprietary blobs or tracking telemetry.
   - Adheres strictly to F-Droid inclusion criteria for organic discovery among privacy-conscious users.
3. **Google Play Store (Mass Market Reach)**:
   - Automated deployment of signed Android App Bundles (AAB) via Google Play Developer API.
   - Maximizes onboarding reach for users actively searching for addiction recovery tools.

---

## 2. Production Technology Stack (2026 Modernized)

### A. Core Framework & Language
* **Framework**: **Flutter 3.x** (Dart 3.x)
* **Rendering Engine**: **Impeller** (for jank-free 60/120 FPS glowing HUD particle animations).

### B. State Management & Architecture
* **State Management**: **Flutter Riverpod 2.x (Code Generation)**
  * Compile-safe dependency injection and reactive stream binding.
* **Architecture Pattern**: **Feature-First Clean Architecture**
  * `Presentation` (Widgets/Controllers) -> `Domain` (Entities/Use Cases) -> `Data` (Repositories/Data Sources).

### C. High-Performance Local Database (Offline-First)
* **Database**: **Drift (SQL-backed Reactive ORM)**
  * *Why Drift over Isar/Hive*: As of 2026, Isar and Hive are deprecated/abandoned. **Drift** is the industry standard—offering rock-solid ACID compliance, compile-time type safety, isolate threading, and reactive stream watchers.
  * *Stored Tables*: HunterProfile, AddictionItems, DailyLogs, OnboardingAssessment, AIQuests, and SystemLaws.

### D. Dual-AI & Networking
* **HTTP Client**: **Dio** with SSE streaming & retry interceptors.
* **1. Groq API (Instant SOS Emergency Response)**:
  * Sub-second streaming CBT grounding scripts & distraction reframes during crisis triggers.
* **2. Google Gemini API (Strategic Reasoning & Task Generation)**:
  * Analyzes onboarding assessment data and daily check-ins to generate personalized daily quests, motivation quotes, and dynamic **System Laws**.

### E. UI Aesthetics, Animations & Audio
* **Typography**: **Google Fonts** (*Outfit* for HUD headers, *JetBrains Mono* for system logs).
* **Animations**: **Flutter Animate** (shimmering cards, glowing borders, level-up confetti).
* **Icons**: **Lucide Icons** / **Phosphor Icons**.
* **Audio Engine**: **AudioPlayers** (synthwave leveling chimes, raid warning sirens).
* **Notifications**: **Flutter Local Notifications** for gamified accountability alerts.

---

## 3. Mobile Package Dependency Matrix (`pubspec.yaml`)

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5
  
  # Database (Drift - 2026 Standard)
  drift: ^2.18.0
  sqlite3_flutter_libs: ^0.5.20
  path_provider: ^2.1.3
  path: ^1.9.0
  
  # Networking & AI
  dio: ^5.4.3
  google_generative_ai: ^0.4.3
  
  # UI, Charts & Animations
  flutter_animate: ^4.5.0
  google_fonts: ^6.2.1
  lucide_icons: ^1.1.0
  fl_chart: ^0.68.0
  
  # Utilities & Audio
  audioplayers: ^6.0.0
  flutter_local_notifications: ^17.1.2
  shared_preferences: ^2.2.3
  uuid: ^4.4.0

dev_dependencies:
  drift_dev: ^2.18.0
  build_runner: ^2.4.9
```
