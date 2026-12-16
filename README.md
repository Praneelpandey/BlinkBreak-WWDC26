<div align="center">

<img src=".github/assets/banner.png" alt="BlinkBreak: play with your eyes. Look up or down to steer, blink to fire." width="100%">

<br><br>

![Swift 6](https://img.shields.io/badge/Swift-6-F05138?style=for-the-badge&logo=swift&logoColor=white)
![iOS 16+](https://img.shields.io/badge/iOS-16%2B-0A84FF?style=for-the-badge&logo=apple&logoColor=white)
![ARKit](https://img.shields.io/badge/ARKit-Face_Tracking-00C2D7?style=for-the-badge)
![No dependencies](https://img.shields.io/badge/Dependencies-0-22CF8D?style=for-the-badge)

### 🏆 Winner, Swift Student Challenge 2026 · Top 350 worldwide

**BlinkBreak is a space shooter you play with your face.**<br>
Look to steer. Blink to fire. Tilt your head to turn into a ghost.

[How to play](#-how-to-play) · [Features](#-features) · [How it works](#-how-it-works) · [Get it](#-get-blinkbreak) · [Privacy](#-privacy)

</div>

---

## 🚀 See it in action

<p align="center">
<img src=".github/assets/gameplay.gif" alt="The ship dodges red glitches and fires its laser" width="280"><br>
<sub>Recorded in the iOS Simulator with touch controls.</sub>
</p>

### Your eyes are the controller

ARKit reads your eyes and head through the front camera, and SpriteKit turns that into flight.

| You do this | The ship does this |
|---|---|
| 👀 Look up or down | Steers up or down |
| 😑 Blink | Fires the laser |
| 🙃 Tilt your head | Barrel rolls into **Ghost Mode** |

**Don't want to use the camera?** Choose *Play with Touch*: drag to steer and tap to fire.

## 📱 Screenshots

<p align="center">
<img src=".github/assets/screen-1.jpg" alt="Hangar with the headline Play with your eyes" width="19%">
<img src=".github/assets/screen-2.jpg" alt="Gameplay with the headline Dodge glitches, blink to strike" width="19%">
<img src=".github/assets/screen-3.jpg" alt="Calibration with the headline Tracks your eyes in real time" width="19%">
<img src=".github/assets/screen-4.jpg" alt="Shipyard with the headline Upgrade your fleet" width="19%">
<img src=".github/assets/screen-5.jpg" alt="Pilot dossier with the headline Build your legacy" width="19%">
</p>

## 🎮 How to play

1. **Calibrate.** Hold your iPhone at face level in good light and start the scan.
2. **Dodge the red glitches.** Each hit costs a shield. Lose them all and the mission ends.
3. **Chain your shots.** Destroy 3, 5 or 10 in a row for **x2**, **x3** and **x5** combos.
4. **Grab power-ups.** Extra Shield, Slow-Mo and Double Laser.
5. **Survive past 60 seconds** and tougher boss nodes can appear.
6. **Take a break.** Pause any time and look away from the screen.

## ✨ Features

### 🛸 Five ships, five flying styles

| Ship | Unlocks at | Style |
|---|:---:|---|
| **Dart** | Start | Balanced |
| **Vanguard** | Level 5 | Fastest |
| **Raptor** | Level 10 | Quick fire, fewer shields |
| **Phantom** | Level 15 | Most agile |
| **Orbital** | Level 20 | Extra shield, slower |

### And there's more

- 🔧 **Shipyard:** engines, wings, trails, shields and cores that change how your ship flies
- 🎖️ **Pilot career:** seven ranks, from Cadet Trainee to Legendary Aviator
- 🎯 **Missions, bounties and achievements** to chase between flights
- 🌌 **Focus Galaxy:** every flight becomes a star
- 📊 **Weekly Blink Score:** a game score based on how often you blink while playing
- 🔊 **Synthesized sound:** every effect is generated in code, with no audio files

## 🧠 How it works

```mermaid
flowchart LR
    A["Front camera"] --> B["ARKit<br>face tracking"]
    B --> C["ARManager<br>gaze, blinks, head tilt"]
    T["Touch controls"] --> D
    C --> D["GameView<br>SwiftUI"]
    D --> E["GameScene<br>SpriteKit"]
    E --> F["Sound and haptics"]
    E --> G["XP, missions, unlocks"]
    G --> H[("Saved on device")]
```

- **Blinks:** ARKit reports how closed each eye is. When **both** pass 0.6, that's a blink, so a wink won't fire.
- **Steering:** up and down gaze is averaged across both eyes, then smoothed so the ship glides instead of jittering.
- **Ghost Mode:** head roll past about 20° triggers it, with a cooldown to prevent accidental repeats.

<details>
<summary><b>📂 Project structure</b></summary>

```
BlinkBreak.swiftpm
├── Package.swift
└── Sources/AppModule
    ├── App/          App entry point and screen flow
    ├── Core/         Face tracking, audio, haptics, motion
    ├── Managers/     XP, missions, unlocks, saved stats
    ├── Models/       Achievements and flight history
    └── Views/        Game, hangar, calibration, reports, settings
```

</details>

### Built with

**SwiftUI** · **SpriteKit** · **ARKit** · **AVFoundation** · **Core Motion** · **Combine**

## 📲 Get BlinkBreak

**Coming soon to the App Store** for iPhone, free to play. ⭐ Star this repo to keep it handy.

## 🔒 Privacy

Face tracking runs on your iPhone. Camera images are never saved, and BlinkBreak doesn't send your data anywhere. There are no accounts, ads or analytics.

[Privacy policy](https://praneelpandey.github.io/blinkbreak-privacy/) · [Support](https://praneelpandey.github.io/blinkbreak-privacy/support.html)

> BlinkBreak is a game, not a medical device. Blink Score does not measure eye health.

---

<div align="center">

<img src=".github/assets/icon.png" alt="BlinkBreak app icon" width="72">

**Made by [Praneel Pandey](https://github.com/Praneelpandey)**

© 2026 Praneel Pandey. All rights reserved.

<sub>BlinkBreak is not open source. The code is here to view as a portfolio project. No license is granted to copy, modify, distribute or publish the code, artwork or app without written permission.</sub>

</div>
