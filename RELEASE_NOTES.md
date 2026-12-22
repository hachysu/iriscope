# Iriscope 1.2

**Release date: 2026-12-22 · Unified Mode automation**

A free stereo-field isolation probe for Windows x64, available as VST3 and CLAP. Iriscope lets you visually isolate any direction, frequency band or depth layer in a mix — and flip to hear everything except the selection.

> 中文：Iriscope 1.2 更新——用一条 Mode 自动化控制三种隔离模式。免费的立体声声场隔离探测仪，Windows x64，提供 VST3 与 CLAP 两个格式。

---

## What's new in 1.2

- A single **Mode** automation parameter now controls all three isolation modes.
  - From low to high the modes are **SPEC → FREQ → SPACE**, each occupying one third of the range. Exactly at 1/3 it switches to FREQ; at 2/3 it switches to SPACE.
  - Clicking the three mode buttons writes **0% / 50% / 100%** respectively. Default is FREQ. Switching modes preserves the LOW and HIGH positions.
- **Upgrading from 1.0 / 1.1:** the mode stored in the project is still read, but old Mask Mode and Space automation curves are **not** merged automatically. Redraw them on the new Mode lane and review existing automation before saving the project.
- A single [`THIRD-PARTY-NOTICES.txt`](https://github.com/Hachysu/iriscope/blob/main/THIRD-PARTY-NOTICES.txt) now covers both VST3 and CLAP, replacing the separate per-format notices files.

> 中文对照：
> - 一条 Mode 自动化控制三种模式：从低到高依次是 SPEC、FREQ、SPACE，各占三分之一；恰好到 1/3 时切到 FREQ，到 2/3 时切到 SPACE。
> - 点击三个按钮分别写入 0%、50%、100%；默认 FREQ；切换时保留 LOW 和 HIGH 的位置。
> - 从 1.0 / 1.1 升级：可读取工程保存时的模式，但旧 Mask Mode 与 Space 自动化曲线不会自动合并，请在新 Mode 轨道上重画并检查原有自动化后再保存工程。
> - 统一的 `THIRD-PARTY-NOTICES.txt` 同时覆盖 VST3 与 CLAP，替代原先分格式的声明文档。

Plugin IDs, parameters and audio processing remain compatible with earlier versions.

---

## Highlights

- **Visual stereo-field map** — a fan-shaped selection for direction, twin arcs for width and bounds. See where every sound sits.
- **Three isolation domains** — FREQ (0–24 kHz), SPEC (−78 to 0 dB), SPACE (near 0% → far 100%), now driven by one Mode parameter.
- **INVERT** — hear what you remove, not just what you keep.
- **Exp. controls** — Attack, Release, Focus and Blur for fine adjustment.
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
- [User manual (PDF, v1.0)](https://github.com/Hachysu/iriscope/releases/download/v1.0/Iriscope-Manual-1.0.pdf)
- [Third-party notices (covers both formats)](https://github.com/Hachysu/iriscope/releases/latest/download/THIRD-PARTY-NOTICES.txt)
- Website & full manual: https://hachysu.github.io/iriscope/

## Installation

Close your DAW, copy `Iriscope.vst3` or `Iriscope.clap` into your host's plugin scan folder, restart and rescan, then insert Iriscope on a **stereo track**. VST3 common paths: `C:\Program Files\Common Files\VST3\` or `C:\Users\<you>\AppData\Local\Programs\Common\VST3\`. CLAP has no single system path — use your DAW's CLAP folder. See the [manual](https://hachysu.github.io/iriscope/) for full instructions and four walkthrough examples.

## Checksums (SHA-256)

| File | SHA-256 |
|---|---|
| `Iriscope.vst3` | `6449778c73e166c3bd4a83d7d9f29b965df563100a6d9b2b8567a054a504f692` |
| `Iriscope.clap` | `7e85551c556fafee71a2f0f5c4f77ddf0bf2d0b9445420b8d536fb2708b71d8f` |
| `THIRD-PARTY-NOTICES.txt` | `f2c67d04b460eef54b9df787ea19ee5537ddaa4f18924847ab324c2eb6161f47` |

Verify with `Get-FileHash <file> -Algorithm SHA256` in PowerShell. Both binaries were scanned with no threats detected.

## Known limitations

- Windows x64 only; stereo tracks only.
- CLAP support varies by host — if unstable, use VST3.
- Sources sharing the same position may be selected together.
- No macOS / Linux / AU / AAX builds at this time.
- When upgrading, old Mask Mode and Space automation curves must be redrawn on the new Mode lane.

## License & feedback

Freeware, not open source. Free for personal and commercial use; resale, redistribution, repackaging and reverse engineering are prohibited. Provided "as is", without warranty. Full terms in [EULA.md](https://github.com/Hachysu/iriscope/blob/main/EULA.md); third-party component licenses in [THIRD-PARTY-NOTICES.txt](https://github.com/Hachysu/iriscope/blob/main/THIRD-PARTY-NOTICES.txt).

Please report bugs on [GitHub Issues](https://github.com/Hachysu/iriscope/issues) — include your DAW and version, OS, plugin format and steps to reproduce.

— Hachysu · https://hachysu.github.io/
