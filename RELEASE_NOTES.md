# Iriscope 1.0

**Release date: 2026-12-17 · Initial public release**

A free stereo-field probe for Windows x64, available as VST3 and CLAP. Iriscope lets you visually isolate any direction, frequency band or depth layer in a mix — and flip to hear everything except the selection.

> 中文：Iriscope 1.0 首发。免费的立体声声像探针，Windows x64，提供 VST3 与 CLAP 两个格式。

---

## Highlights

- **Visual stereo-field map** — a diamond for direction, twin arcs for width and bounds. See where every sound sits.
- **Three isolation domains** — FREQ (0–24 kHz), SPEC (−78 to 0 dB), SPACE (near 0% → far 100%).
- **INVERT** — hear what you remove, not just what you keep.
- **Exp. controls** — Attack, Release, Sharpness and Blur for fine adjustment.
- **Zero Latency & ECO** — low-latency monitoring for tracking and live use; reduced UI motion without changing sound.
- **Free, offline, no account** — no login, no activation, no telemetry, no network calls.

## Formats & system requirements

| Item | Detail |
|---|---|
| Formats | VST3, CLAP (two separate files, identical functionality) |
| OS | Windows x64 (64-bit) |
| Host | 64-bit DAW supporting VST3 or CLAP; insert on a stereo track |
| Price | Free — no account or registration required |

**Not available yet:** macOS / Linux builds and AU / AAX formats are still in development; ports and corresponding implementations are planned for a later release.

## Downloads

- [Iriscope.vst3](https://github.com/Hachysu/iriscope/releases/latest/download/Iriscope.vst3)
- [Iriscope.clap](https://github.com/Hachysu/iriscope/releases/latest/download/Iriscope.clap)
- [User manual (PDF)](https://github.com/Hachysu/iriscope/releases/download/v1.0/Iriscope-Manual-1.0.pdf)
- Website & full manual: https://hachysu.github.io/iriscope/

## Installation

Close your DAW, copy `Iriscope.vst3` or `Iriscope.clap` into your host's plugin scan folder, restart and rescan, then insert Iriscope on a **stereo track**. VST3 common paths: `C:\Program Files\Common Files\VST3\` or `C:\Users\<you>\AppData\Local\Programs\Common\VST3\`. CLAP has no single system path — use your DAW's CLAP folder. See the [manual](https://hachysu.github.io/iriscope/) for full instructions and four walkthrough examples.

## Checksums (SHA-256)

| File | SHA-256 |
|---|---|
| `Iriscope.vst3` | `722b40b726bf79118ff74224a75d8a090abc7ca1578465f8607cc1852e664241` |
| `Iriscope.clap` | `6208845d8821fa949473679ac567e87370b0be1be98369428bca5c6840da3113` |

Verify with `Get-FileHash <file> -Algorithm SHA256` in PowerShell. Both binaries were scanned with no threats detected.

## Known limitations

- Windows x64 only; stereo tracks only.
- CLAP support varies by host — if unstable, use VST3.
- Sources sharing the same position may be selected together.
- No macOS / Linux / AU / AAX builds at this time.

## License & feedback

Freeware, not open source. Free for personal and commercial use; resale, redistribution, repackaging and reverse engineering are prohibited. Provided "as is", without warranty. Full terms in [EULA.md](https://github.com/Hachysu/iriscope/blob/main/EULA.md).

Please report bugs on [GitHub Issues](https://github.com/Hachysu/iriscope/issues) — include your DAW and version, OS, plugin format and steps to reproduce.

— Hachysu · https://hachysu.github.io/
