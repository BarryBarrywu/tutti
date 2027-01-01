<p align="right">English · <a href="README.zh.md">中文</a></p>

<p align="center"><img src="docs/screenshots/icon.png" width="80" alt="Tutti app icon"></p>
<h1 align="center">Tutti</h1>
<p align="center"><strong>Audio and display controls in the Mac menu bar.</strong><br>Play through headphones and speakers together, choose an output for each app, and adjust display brightness from the same panel.</p>

<p align="center">
  <a href="https://github.com/BarryBarrywu/tutti/releases/latest/download/Tutti.dmg"><strong>Download for Mac</strong></a> ·
  <a href="https://tutti.barrybarrywu.com/">Website</a> ·
  <a href="https://tutti.barrybarrywu.com/docs/">Documentation</a> ·
  <a href="https://github.com/BarryBarrywu/tutti/releases">Releases</a>
</p>
<p align="center">
  <img src="https://img.shields.io/github/v/release/BarryBarrywu/tutti?style=flat-square&color=blue&label=release" alt="Release">
  <img src="https://img.shields.io/badge/macOS-13.0+-000000?style=flat-square&logo=apple&logoColor=white" alt="macOS 13+">
  <img src="https://img.shields.io/github/downloads/BarryBarrywu/tutti/total?style=flat-square&color=orange&label=downloads" alt="Downloads">
</p>
<p align="center"><sub>No virtual audio driver or system extension</sub></p>

<p align="center">
  <img src="docs/screenshots/mac-sound-displays.png" width="780" alt="Tutti light and dark menu bar panels showing multi-output audio including HomePod and AirPods Max, per-app volume and routing, presets, and Studio Display brightness and mode controls.">
</p>

## Install

[Download the latest DMG](https://github.com/BarryBarrywu/tutti/releases/latest/download/Tutti.dmg) and move Tutti to Applications, or install via Homebrew:

```bash
brew install --cask brewforge/extras/tutti
```

Click the menu bar icon, select one or more outputs to play together, and adjust group or individual volume. Updates are checked automatically, and existing Pro owners get 2.x updates at no extra charge.

## What Tutti does

- **Multi-output & AirPlay / HomePod:** Play across local speakers, headphones, and AirPlay 2 / HomePod (stereo pairs, home theater, Apple TV, password-protected speakers, free HomePod Sound Glow on audioOS 27.2+, and per-output Volume Limit with Volume Cap & Fixed Volume). Pro adds 2.0 stereo split and automatic microphone Latency Calibration with ±1 ms fine-tuning.
- **Per-app volume, routing & effects:** Per-app volume, Turbo boost, and App Route to local or AirPlay / HomePod outputs are free. Pro adds per-app EQ, left/right balance, and Audio Units with automatic crash quarantine.
- **Output tuning & recording (Pro):** Per-output 6-band EQ, offline headphone correction, ordered Audio Unit chains, plus Input Mix (stereo) and Split Input (4-channel) for recording.
- **Display control (macOS 15+):** Brightness, resolution, refresh rate, existing HiDPI modes, main display, temporary secondary-display disconnection, and Disable Hardware Control (DDC) with automatic software-dimming fallback (free); Pro adds Brightness Upscaling on eligible displays.
- **Presets, Automations & Timers:** Keep Awake (with 20% MacBook battery protection) and Timed Actions are free. Pro adds combined audio + display Presets, partial and Temporary Presets, and 12 built-in Scene Automation templates with automatic restoration.
- **Hardware & AI control:** Native keyboard volume and brightness keys (permissionless by default on macOS 27.3+), [Tutti Remote for iPhone](https://apps.apple.com/app/tutti-remote/id6788375184), MIDI controllers, [Stream Deck+](https://marketplace.elgato.com/product/tutti-5a8e8285-f21a-40d7-b611-c15042314b84), [Raycast](https://www.raycast.com/Barrybarrywu/tutti), Shortcuts, and [CLI & MCP](https://tutti.barrybarrywu.com/docs/automation/#cli-mcp).

AI assistants can use the [Agent Setup Instructions](https://raw.githubusercontent.com/BarryBarrywu/tutti/main/llms.txt) to install and connect Tutti, and the [Agent Skill](skills/tutti/SKILL.md) to operate it.

Explore the [interactive demo](https://tutti.barrybarrywu.com/), [menu bar icon states](https://tutti.barrybarrywu.com/docs/troubleshooting/#f26), and [full documentation](https://tutti.barrybarrywu.com/docs/).

## Free & Pro

- **Free, no time limit:** Multi-output playback (including AirPlay 2 / HomePod and Sound Glow), per-output Volume Limit (Volume Cap & Fixed Volume), per-app volume, Turbo boost, App Route, Audio Guard, display brightness and modes, temporary secondary-display disconnection, DDC software-dimming fallback, Keep Awake, Timed Actions, and read-only CLI & MCP (plus manual `keep-awake` and `countdown`).
- **Pro — one-time purchase (US$19.99 / 1 Mac, US$34.99 / 2 Macs, tax included, 7-day trial, 14-day refund):** Combined audio + display Presets & Scene Automations, per-app and output EQ, offline headphone correction, Audio Units, 2.0 stereo split, automatic Latency Calibration, Input Mix / Split Input, Brightness Upscaling, hardware controllers (iPhone Remote, MIDI, Stream Deck, Raycast, Shortcuts), and write/control CLI & MCP. Free features keep working after the trial, and 2.x updates are free.

Tutti Remote is free to download on iPhone; controlling your Mac requires Tutti Pro. [Compare plans and get Pro](https://tutti.barrybarrywu.com/#pricing).

## Compare Tutti, SoundSource, FineTune, and BetterDisplay

Tutti Pro combines multi-output audio, per-app controls, and display settings into unified presets and Scene Automations. SoundSource focuses on system-wide Audio Unit routing, FineTune on open-source per-app volume and routing, and BetterDisplay on virtual screens and custom resolutions.

| Workflow | Tutti | SoundSource 6 | FineTune | BetterDisplay 5 |
|---|---|---|---|---|
| Multi-output playback | Free (local, AirPlay & HomePod + Sound Glow); Pro adds 2.0 stereo split, auto Latency Calibration & ±1 ms tuning | Output groups, incl. AirPlay | Multi-device routing | Not listed |
| Per-app volume, routing & effects | Volume, Turbo & App Route (Free); EQ, balance & Audio Units (Pro) | Volume, 10-band EQ & routing | Volume, 10-band EQ & routing | Not listed |
| Output processing & effects | 6-band EQ, offline headphone correction, Audio Units with crash quarantine (Pro) | Headphone EQ, Audio Units | AutoEQ headphone correction | Not listed |
| Recording input mixing | Input Mix (stereo) & Split Input (4-ch) | Not listed | Not listed | Not listed |
| Display control | Brightness, modes, upscaling, temporary disconnect, DDC fallback | Not listed | Not listed | Brightness, flexible HiDPI, virtual screens & more |
| Combined audio + display presets & automations | Presets, partial/Temporary Presets & Scene Automations (Pro); Keep Awake & Timed Actions (Free) | Not listed | Not listed | Not listed |
| Companion iPhone remote | Tutti Remote | Not listed | Not listed | Not listed |
| Other strengths | MIDI, Stream Deck, CLI & MCP (audio, display & automation) | System-wide Audio Unit routing | Open-source | Custom resolutions, virtual displays, PIP, 3D LUTs |
| Installation | No virtual audio driver or system extension | ARK plugin + audio permissions | App + audio capture permission | App installation |

“Not listed” means the cited official documentation does not advertise that workflow, not that it is impossible. Documentation comparison only; Tutti's system and display requirements apply.

Tutti reflects version 2.5; third-party comparisons are from September 19, 2026: [SoundSource features](https://rogueamoeba.com/soundsource/) & [requirements](https://rogueamoeba.com/support/manuals/soundsource/?page=Permissions), [FineTune](https://github.com/ronitsingh10/FineTune#readme), and [BetterDisplay](https://github.com/waydabber/BetterDisplay#readme).

## Requirements & Support

| Requirement | Supported capabilities |
|---|---|
| **macOS 13+** | Local multi-output audio, Keep Awake (20% cutoff on MacBooks), Timed Actions, keyboard volume keys, Scene Automations & Temporary Presets (core triggers), automatic Latency Calibration (mic + Microphone permission, Pro) |
| **macOS 14.4+** | AirPlay 2 & HomePod (System Audio Recording permission; Sound Glow needs audioOS 27.2+), per-app volume / Turbo / App Route (Free), app effects, output processing & Input Mix / Split Input (Pro) |
| **macOS 15+** | Display controls, keyboard brightness keys, Disable Hardware Control (DDC) & software-dimming fallback (display-dependent); temporary secondary-display disconnection (Apple Silicon) |
| **macOS 27.3+** | Permissionless keyboard volume & brightness key takeover by default (earlier macOS defaults to Full Compatibility) |
| **Peripherals (Pro)** | CoreMIDI-compatible MIDI 1.0 controller; Stream Deck software 7.1+; Tutti Remote on iPhone (iOS 2.1.0+ for AirPlay & HomePod) |

**Compatibility & troubleshooting:** See [Troubleshooting](https://tutti.barrybarrywu.com/docs/troubleshooting/) (AirPlay/HomePod access, permissions, Audio Unit quarantine, Input Mix), the [Brightness Upscaling guide](https://tutti.barrybarrywu.com/docs/displays/#upscaling), and [Bluetooth synchronization limits](https://tutti.barrybarrywu.com/blog/fix-bluetooth-audio-delay-mac/).

**Support & community:** [Documentation](https://tutti.barrybarrywu.com/docs/) · [GitHub Issues](https://github.com/BarryBarrywu/tutti/issues) · [support@barrybarrywu.com](mailto:support@barrybarrywu.com) · [Discord](https://tutti.barrybarrywu.com/discord) · [X](https://x.com/BarryBarrywu) · [Instagram](https://www.instagram.com/iambarrywu/) · [Threads](https://www.threads.com/@iambarrywu) · [Reddit](https://www.reddit.com/user/BarryBarrywu/) · [YouTube](https://www.youtube.com/channel/UCMQPgVXHALPedLmt_EhVygw) · [Telegram](https://t.me/tuttiapp)

Tutti is closed-source; binaries are distributed under the [EULA](https://tutti.barrybarrywu.com/terms/) and this repository hosts releases, update metadata, and issue reports. Display brightness builds on [Crisp](https://github.com/didriksg/Crisp) — thanks to didriksg and its contributors.
