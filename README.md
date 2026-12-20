# Iriscope

![free](https://img.shields.io/badge/price-FREE-brightgreen) ![platform](https://img.shields.io/badge/platform-Windows%20x64-blue) ![formats](https://img.shields.io/badge/formats-VST3%20%7C%20CLAP-purple) ![license](https://img.shields.io/badge/license-Freeware-lightgrey)

A free stereo-field isolation probe for Windows x64 (VST3 / CLAP). Isolate a sound by direction, frequency band or depth, and invert the selection to hear everything else.

一款免费的立体声声场隔离探针，支持 Windows x64（VST3 / CLAP）。可按方向、频段或距离隔离声音，并用反相对照听到其余部分。

> Website & manual: **https://hachysu.github.io/iriscope/**

![Iriscope interface](assets/Screenshots/Iriscope-FREQ.png)

---

## Features

- **Visual pan positioning** — a diamond sets direction; twin arcs set width and frequency/depth bounds.
- **Three isolation modes** — FREQ (frequency), SPEC (signal level), SPACE (perceived distance/depth).
- **INVERT comparison** — solo the selection, then flip to hear everything except it.
- **Zero Latency** — for tracking and live monitoring.
- **ECO** — reduced interface load.

Iriscope is an analysis / isolation utility, not an EQ or a spectrum analyzer.

## Screenshots

| FREQ mode | SPEC mode |
|---|---|
| ![FREQ](assets/Screenshots/Iriscope-FREQ.png) | ![SPEC](assets/Screenshots/Iriscope-SPEC.png) |

| SPACE + Exp. | INVERT |
|---|---|
| ![SPACE](assets/Screenshots/Iriscope-SPACE-Exp.png) | ![INVERT](assets/Screenshots/Iriscope-Invert.png) |

## Download

Grab the latest release, or pick a specific version from [Releases](https://github.com/Hachysu/iriscope/releases).

| File | Format | Link |
|---|---|---|
| `Iriscope.vst3` | VST3 (Windows x64) | [Download](https://github.com/Hachysu/iriscope/releases/latest/download/Iriscope.vst3) |
| `Iriscope.clap` | CLAP (Windows x64) | [Download](https://github.com/Hachysu/iriscope/releases/latest/download/Iriscope.clap) |
| User manual (PDF) | 中文 | [Download](https://github.com/Hachysu/iriscope/releases/download/v1.0/Iriscope-Manual-1.0.pdf) |

Both files have identical functionality — install whichever your DAW supports. Installing both is fine.

## Installation

1. Close your DAW.
2. Copy the plugin file into your host's scan folder:
   - **VST3** — `C:\Program Files\Common Files\VST3\` or `C:\Users\<you>\AppData\Local\Programs\Common\VST3\`
   - **CLAP** — your DAW's CLAP folder, or `C:\Program Files\Common Files\CLAP\` (then add it in your DAW's plugin-path settings)
3. Restart your DAW and rescan plugins.
4. Insert **Iriscope** on a **stereo track**.

CLAP has no single system-wide path; refer to your DAW's documentation. Full instructions, controls and four walkthrough examples are in the [manual](https://hachysu.github.io/iriscope/).

## System requirements & compatibility

| Item | Requirement |
|---|---|
| OS | Windows x64 (64-bit) |
| Host | 64-bit DAW supporting VST3 or CLAP |
| Track | Stereo track (the plugin processes stereo) |
| Network | None required — fully offline |

**macOS / Linux builds and AU / AAX formats are not available yet.** They are still in development; ports and corresponding implementations are planned for a later release. Currently only Windows x64 in VST3 and CLAP is provided.

If CLAP is unstable in your host, use the VST3 version. For tracking or live use, enable **Zero Latency** to avoid monitoring delay.

## Verify your download

Each binary is scanned and its SHA-256 published below so you can confirm you received the official file. See [`SHA256SUMS.txt`](SHA256SUMS.txt).

| File | SHA-256 |
|---|---|
| `Iriscope.vst3` | `39d091351f233d4a65c721b4ff6b0c8406b86a5de41b91cf26a79e5fb159edfc` |
| `Iriscope.clap` | `3bd912d541340b347d3f61ba2d06171f896e3f0511ac6e22fc6ec8f99461f326` |

Verify on Windows with:

```powershell
Get-FileHash .\Iriscope.vst3 -Algorithm SHA256
```

## License

Iriscope is **freeware, not open source**. Free for personal and commercial use. **Resale, redistribution, repackaging and reverse engineering are prohibited.** Provided "as is", without warranty. See [EULA.md](EULA.md) for the full terms.

## Feedback & support

Open an issue: **https://github.com/Hachysu/iriscope/issues**. Please include your DAW and version, OS, plugin format, and steps to reproduce.

## Author

**Hachysu** — https://hachysu.github.io/

## Changelog

- **v1.1** — Stability improvements for VST3 loading, project recall and multi-instance use; refreshed pupil/iris colors with music-reactive eye brightness; version number above the credit line and unified manufacturer name ("Hachysu") in both formats. Plugin IDs, parameters and audio processing unchanged.
- **v1.0** — Initial public release. VST3 + CLAP for Windows x64.
