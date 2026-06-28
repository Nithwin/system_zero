# Contributing to System Zero ⚔️

Welcome, Hunter! We are thrilled that you are interested in contributing to **System Zero**—the cyberpunk Solo Leveling gamified addiction recovery app. Whether you are fixing bugs, adding new RPG mechanics, improving animations, or enhancing dual-AI reasoning, your contributions help thousands of Hunters level up their lives.

---

## Table of Contents
1. [Code of Conduct](#code-of-conduct)
2. [Getting Started](#getting-started)
3. [Development Setup](#development-setup)
4. [Architecture & Guidelines](#architecture--guidelines)
5. [Git Workflow & Branching](#git-workflow--branching)
6. [Commit Message Guidelines](#commit-message-guidelines)
7. [Working with Drift & Riverpod](#working-with-drift--riverpod)
8. [AI Integration Rules (Groq & Gemini)](#ai-integration-rules-groq--gemini)
9. [Submitting a Pull Request](#submitting-a-pull-request)

---

## Code of Conduct
By participating in this project, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md). We foster a welcoming, respectful, and encouraging environment for all contributors.

---

## Getting Started

Before diving into code, please familiarise yourself with our documentation:
* **[README.md](README.md)**: Project overview and features.
* **[tech_stack.md](tech_stack.md)**: Detailed technical specifications, packages, and architecture decisions.
* **[plan.md](plan.md)**: Phased implementation roadmap and core mechanics.

---

## Development Setup

### Prerequisite Requirements
* **Flutter SDK**: `^3.12.0` or higher (Dart `^3.x`)
* **IDE**: VS Code, Android Studio, or Cursor with Flutter/Dart plugins
* **Git**: Installed and configured

### Local Setup Instructions
1. **Fork the Repository** on GitHub.
2. **Clone your fork locally**:
   ```bash
   git clone https://github.com/<your-username>/system_zero.git
   cd system_zero
   ```
3. **Install dependencies**:
   ```bash
   flutter pub get
   ```
4. **Run Code Generation** (Required for Riverpod & Drift DB):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
5. **Set up Environment Variables**:
   Create a `.env` file in the root directory (or configure via `--dart-define`) for your AI API keys during development:
   ```env
   GROQ_API_KEY=your_groq_api_key_here
   GEMINI_API_KEY=your_gemini_api_key_here
   ```
6. **Run the App**:
   ```bash
   flutter run
   ```

---

## Architecture & Guidelines

System Zero strictly adheres to **Feature-First Clean Architecture**:

```text
lib/
├── core/         # Shared utilities, HUD theme tokens, constants, network & audio engines
├── data/         # Local Drift database schema, API datasources, repository implementations
├── domain/       # Pure domain models, entities, and repository interfaces
└── presentation/ # UI widgets, Riverpod controllers, HUD screens, and charts
```

### UI & Styling Rules
* **Theme**: Use dark mode cyberpunk glassmorphism design tokens defined in `core/theme/`. Avoid generic UI elements.
* **Animations**: Use `flutter_animate` for smooth 60/120 FPS particle effects, glowing borders, and level-up celebrations.
* **Typography**: Always use pre-configured fonts (*Outfit* for HUD headers, *JetBrains Mono* for system metrics).

---

## Git Workflow & Branching

We use a feature-branch workflow. Never push directly to the `main` branch.

1. Create a descriptive branch from `main`:
   * Feature: `feature/sos-raid-animation`
   * Bugfix: `fix/drift-streak-calculation`
   * Docs: `docs/readme-update`
   * Refactor: `refactor/riverpod-state-notifier`
2. Keep commits focused and atomic.
3. Keep your branch synced with upstream `main` regularly.

---

## Commit Message Guidelines

We follow the [Conventional Commits](https://www.conventionalcommits.org/) specification:

```text
<type>(<scope>): <short description>
```

**Types:**
* `feat`: A new feature or system mechanic
* `fix`: A bug fix
* `docs`: Documentation changes
* `style`: Code style changes (formatting, missing semicolons, etc.)
* `refactor`: Code refactoring without changing observable functionality
* `perf`: Performance improvements (e.g., Impeller optimization)
* `test`: Adding or updating tests
* `chore`: Maintenance tasks, dependency updates

**Examples:**
* `feat(hud): add cyberpunk glowing XP progress bar`
* `fix(db): resolve streak calculation overflow in Drift schema`
* `docs(contributing): update build runner commands`

---

## Working with Drift & Riverpod

Whenever you modify local database schemas (`lib/data/local/`) or Riverpod annotated providers (`@riverpod`), you **must** regenerate the auto-generated files:

```bash
# Watch mode during active development
dart run build_runner watch --delete-conflicting-outputs

# One-time build before committing
dart run build_runner build --delete-conflicting-outputs
```

* Ensure no generated files (`*.g.dart`, `*.freezed.dart`) have syntax errors before submitting your PR.

---

## AI Integration Rules (Groq & Gemini)

System Zero integrates dual AIs:
1. **Groq API**: Used exclusively for low-latency, real-time streaming responses (e.g., SOS Raid panic button grounding scripts).
2. **Google Gemini API**: Used for deep reasoning, analyzing onboarding assessment profiles, and dynamic daily quest generation.

**Rules:**
* Never hardcode API keys in source files.
* Handle network timeouts and API rate limits gracefully with failover offline prompts.
* Ensure all AI prompts maintain the immersive *Solo Leveling* RPG persona (addressing the user as "Hunter", referring to discipline as "Stats", etc.).

---

## Submitting a Pull Request

1. Push your changes to your remote fork:
   ```bash
   git push origin feature/your-feature-name
   ```
2. Open a Pull Request against the `main` branch of the upstream repository.
3. Fill out the Pull Request template completely.
4. Ensure all automated CI checks (flutter analyze, tests, formatting) pass.
5. Request a review from project maintainers (`@Nithwin` / `@shadow`).

Thank you for contributing to **System Zero**. Let's awaken our potential together! ⚔️
