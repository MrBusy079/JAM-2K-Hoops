# JAM 2K — Arcade Hardwood Basketball

A mobile-first, full-screen 2v2 basketball game blending the over-the-top arcade chaos of **NBA Jam** with the skill timing, badges, and broadcast polish of **NBA 2K**.

- **Play in Browser (Live):** https://jam2k-hoops-ffltloeq5a-ue.a.run.app
- **Download Android APK (v1.0.0):** [JAM-2K-Hoops.apk](https://github.com/MrBusy079/JAM-2K-Hoops/releases/download/v1.0.0/JAM-2K-Hoops.apk) (or `releases/JAM-2K-Hoops.apk` in this repo — runs 100% offline!)

## Install on Android

1. Download **`JAM-2K-Hoops.apk`** directly on your Android phone from the [v1.0.0 Release](https://github.com/MrBusy079/JAM-2K-Hoops/releases/tag/v1.0.0).
2. Tap the downloaded APK file and allow **Install unknown apps** if prompted.
3. Launch **JAM 2K Hoops** from your home screen — works full-screen in portrait or landscape, even offline!

### Build the APK Yourself

Requires Android SDK 35 (`build-tools/35.0.0`, `platforms/android-35`) and JDK 11+:

```bash
./android/build-apk.sh
```

The signed APK is written to `releases/JAM-2K-Hoops.apk`.

## Features

### NBA Jam Spirit
- **High-Flying 2v2 Arcade Dunks** — Tomahawk, 360° Windmill, Cradle, and backboard-shattering Meteor Front-Flip dunks with screen shake, camera flashbulbs, and slow-mo impact.
- **Heating Up & On Fire** — Hit 3 straight buckets to ignite the basketball and net with infinite turbo, expanded dunk range, and boosted shot windows.
- **Alley-Oop Lobs & Jam Shoves** — One-tap lob passes when your teammate flashes `OOP!` near the rim, plus Turbo + Steal shoves on defense.
- **Big Head Mode** — Iconic oversized arcade heads enabled by default (toggleable anytime).
- **Procedural Audio & Voice Callouts** — Synthesized Web Audio arena SFX (dribble, swish, green chime, dunk boom, glass shatter, crowd roar, buzzer, arena organ) plus optional arcade voice callouts.

### NBA 2K Spirit
- **Curved 2K Shot Meter & Skill Dunk Meter** — Hold and release Shoot in the green sweet spot for guaranteed **GREEN RELEASE!** swishes and unblockable **GREEN POSTER!** dunks.
- **Shot Contest % & Badges** — Real proximity/jump coverage feedback (`Wide Open` to `Smothered %`) with live badge popups (*HOF Posterizer*, *HOF Limitless*, *HOF Ankle Breaker*, *HOF Clamps*, *HOF Deadeye*, *HOF Rim Protector*, *HOF Dimer*).
- **Takeover Meter & Teammate Grade** — Build Takeover to 100% and activate archetype boosts while climbing from `C` to `A+`.
- **6 Iconic Duos, Modes & Box Score** — Play **First to 21** or **2×2:00 Timed** (with Overtime) across **Rookie**, **All-Star**, and **HOF** difficulties, complete with live box scores and post-game MVP awards.

## Controls

### Mobile / Touch
- **Left Thumb**: 360° Analog Virtual Joystick
- **Right Thumb**: `SHOOT / DUNK` (hold & release for Green Meter; `BLOCK` on defense), `PASS / OOP!` (`SWITCH` on defense), `CROSS` (`STEAL / SHOVE` on defense), `TURBO`, and pulsing `TAKEOVER` button when charged.
- Supports both **Portrait** and **Landscape** orientations.

### Desktop Keyboard
- **Move**: `WASD` or Arrow Keys
- **Shoot (Hold) / Dunk / Block**: `Space` or `J`
- **Pass / Alley-Oop / Switch Defender**: `K` or `X`
- **Crossover / Steal & Shove**: `L` or `E`
- **Turbo**: `Shift`
- **Activate Takeover**: `T`
- **Pause & Live Box Score**: `P` or `Esc`

## Run Web Version Locally

Requires Node.js 22+ (zero external npm dependencies):

```bash
npm start
```

Open `http://localhost:8080` in your browser.
