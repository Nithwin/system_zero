<div align="center">

# ⚔️ SYSTEM ZERO
### The Cyberpunk Solo Leveling Addiction Recovery App

[![License: MIT](https://img.shields.io/badge/License-MIT-00e5ff.svg?style=for-the-badge&logo=opensourceinitiative&logoColor=black)](LICENSE)
[![Flutter Version](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Riverpod](https://img.shields.io/badge/State_Management-Riverpod_2.x-7952B3?style=for-the-badge&logo=dart&logoColor=white)](https://riverpod.dev)
[![Database: Drift](https://img.shields.io/badge/Database-Drift_SQL-ff6d00?style=for-the-badge&logo=sqlite&logoColor=white)](https://drift.simonbinder.eu/)
[![PRs Welcome](https://img.shields.io/badge/PRs-Welcome-00e676?style=for-the-badge&logo=github&logoColor=black)](CONTRIBUTING.md)

<p align="center">
  <b>Awaken your potential. Reclaim your wasted time. Ascend from E-Rank to S-Rank Hunter.</b><br>
  An offline-first, gamified recovery ecosystem powered by Flutter, Drift DB, Groq, and Gemini AI.
</p>

[Report Bug](.github/ISSUE_TEMPLATE/bug_report.md) · [Request Feature](.github/ISSUE_TEMPLATE/feature_request.md) · [Contributing Guide](CONTRIBUTING.md) · [Security Policy](SECURITY.md)

</div>

---

## 🌟 Overview

**System Zero** transforms multi-addiction recovery into a high-stakes RPG experience inspired by *Solo Leveling*. Traditional tracking apps fail because they rely solely on passive streak counting. System Zero combines deep psychological onboarding, real-time historical opportunity cost calculations, and reactive dual-AI intelligence within a glowing, glassmorphism cyberpunk HUD.

Whether fighting against pornography, compulsive scrolling (Reels/Shorts), gaming addiction, substance use, or junk food, System Zero equips you with the tools, quests, and immediate panic-button reframes to break free and level up real-world attributes.

---

## 🔥 Key Features

### 1. 🛡️ Deep Awakening Assessment (Seed-Inspired)
* Comprehensive onboarding flow evaluating demographics, moral frameworks (Secular, Faith-based, or Stoic), and trigger patterns.
* Multi-addiction targeting: **Pornography, Masturbation/Lust, Reels/Shorts, Gaming, Smoking/Drinking, Junk Food**.
* Generates a personalized Hunter Contract and customizes daily grounding philosophies.

### 2. ⏳ Time Shadow & Opportunity Cost Engine
* **Historical Wasted Time Matrix**: Converts lost daily hours into months and years.
* **Alternative Reality Equivalence**: Interactive `fl_chart` visualizations displaying exact equivalents in *Books Read*, *Coding Languages Mastered*, or *Marathons Trained*.
* **Financial Shadow Calculator**: Computes 10-year compounded investment value of money lost to microtransactions and habits.

### 3. ⚡ Cyberpunk RPG HUD & Gamification
* **Hunter Rank Progression**: Ascend from **E-Rank** up to the legendary **S-Rank**.
* **Live Attribute Stats**: Earn XP to level up core attributes: *Willpower*, *Discipline*, *Focus*, and *Vitality*.
* **Reactive Multi-Timer Matrix**: Live sub-second streak counters with glowing particle celebrations (`flutter_animate`).

### 4. 🤖 Dual-AI Intelligence
* **🚨 Groq API (SOS Boss Raid Button)**: Sub-second streaming CBT grounding scripts, panic reframes, and breathing prompts during acute urges.
* **🧠 Google Gemini API (System Laws & Quests)**: Deep strategic reasoning that audits your daily check-in logs to generate dynamic tasks and daily System Laws.

### 5. 🔒 Offline-First & Privacy Obsessed
* Built with **Drift SQL Database** ensuring rock-solid ACID compliance, isolate multi-threading, and zero data leakage. Your sensitive habits remain encrypted and strictly on your device.

---

## 🏗️ Tech Stack & Architecture

System Zero is engineered following **Feature-First Clean Architecture** and cutting-edge mobile standards:

| Component | Technology | Description |
| :--- | :--- | :--- |
| **Core Framework** | Flutter 3.x (Dart 3.x) | High-performance cross-platform rendering via Impeller engine |
| **State Management** | Riverpod 2.x (CodeGen) | Compile-safe reactive dependency injection & stream watchers |
| **Local Database** | Drift ORM (SQLite3) | Reactive SQL tables with offline-first persistence |
| **Networking & AI** | Dio + Groq + Gemini | Streaming SSE client with automated retry interceptors |
| **UI Aesthetics** | Flutter Animate + Google Fonts | Cyberpunk glassmorphism, Outfit font headers & glowing borders |
| **Data Visualization** | fl_chart | Dynamic smooth curve charts for Opportunity Cost metrics |

---

## 🚀 Getting Started

### Prerequisites
* **Flutter SDK**: `^3.12.0`
* **Dart SDK**: `^3.x`

### Installation

1. **Clone the repository**:
   ```bash
   git clone https://github.com/Nithwin/system_zero.git
   cd system_zero
   ```

2. **Install Flutter packages**:
   ```bash
   flutter pub get
   ```

3. **Run build_runner (Required for Drift & Riverpod CodeGen)**:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Launch on your device or emulator**:
   ```bash
   flutter run
   ```

---

## 📦 Open Source Distribution Strategy

System Zero distributes official releases automatically through a multi-channel GitHub Actions CI/CD pipeline:

1. **GitHub Releases**: Universal APKs, Split ABIs, and Desktop binaries attached to tagged releases.
2. **F-Droid**: Privacy-hardened build stripped of tracking telemetry for open-source purists.
3. **Google Play Store**: Signed Android App Bundles (AAB) deployed for mass market reach.

---

## 🤝 Contributing

System Zero is built **by Hunters, for Hunters**. We welcome open-source contributions of all skill levels! Whether you want to design new boss raid animations, add localization, or refine Drift database queries, we love your input.

Please read our **[Contributing Guide](CONTRIBUTING.md)** and our **[Code of Conduct](CODE_OF_CONDUCT.md)** before submitting a pull request.

### Quick Contribution Steps:
1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingMechanic`)
3. Commit your Changes (`git commit -m 'feat(hud): add glowing aura effect'`)
4. Push to the Branch (`git push origin feature/AmazingMechanic`)
5. Open a Pull Request

---

## 🏆 Hunters Hall of Fame (Contributors)

Thanks go to these wonderful people and Hunters who have dedicated their time and code to leveling up System Zero:

<!-- ALL-CONTRIBUTORS-LIST:START - Do not remove or modify this section -->
<table align="center">
  <tr>
    <td align="center">
      <a href="https://github.com/Nithwin">
        <img src="https://github.com/Nithwin.png" width="100px;" alt="Nithwin"/>
        <br />
        <sub><b>Nithwin (Shadow)</b></sub>
      </a>
      <br />
      <span title="Project Founder & Architect">👑 Project Architect</span>
      <br />
      <span title="Code">💻</span> <span title="Design">🎨</span> <span title="Documentation">📖</span>
    </td>
    <td align="center">
      <a href="https://github.com/Nithwin/system_zero/graphs/contributors">
        <img src="https://images.weserv.nl/?url=ui-avatars.com/api/?name=Open+Source&background=00e5ff&color=000&size=100&rounded=true" width="100px;" alt="Future Contributor"/>
        <br />
        <sub><b>Join the Raid!</b></sub>
      </a>
      <br />
      <span title="Community Hunter">⚔️ S-Rank Contributor</span>
      <br />
      <a href="CONTRIBUTING.md"><b>Submit a PR</b></a>
    </td>
  </tr>
</table>
<!-- ALL-CONTRIBUTORS-LIST:END -->

> **Want your profile featured here?** Check out our [good first issues](https://github.com/Nithwin/system_zero/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22) and submit your first PR today!

---

## 📄 License

Distributed under the MIT License. See **[LICENSE](LICENSE)** for more information.

---

<div align="center">
  <p>Built with ⚡ & 💙 by the System Zero Open Source Community.</p>
</div>
