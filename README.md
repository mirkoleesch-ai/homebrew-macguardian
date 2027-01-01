# MacGuardian AI — Official Releases & Homebrew Tap

<p align="left">
  <img src="assets/macguardian-logo.png" alt="MacGuardian AI Logo" width="88" height="88" />
</p>

**100% Native Swift & SwiftUI Menu Bar System Monitor, Self-Learning Optimizer, Wi-Fi Hotspot Shield & Live AI-Attack Defense for All Apple Silicon Macs — MacBook Air to M4 Max Mac Studio (`macOS 14+`, Feather-Light 1.4 MB Binary, Zero Third-Party Dependencies, Native in 8 Languages: `EN, DE, JA, ES, FR, 简体中文, PT, 한국어`).**

![MacGuardian AI v1.2.0 — Live ClickFix & Invisible Unicode U+E0001 MCP Attack Interception in RAM](assets/attack-demo.gif)

| AI Defense Shield & Attack Log | Apple Silicon Telemetry & Ollama/MLX Tuning |
| :---: | :---: |
| ![AI Defense Shield & Attack Log](screenshots/screenshot-protection.png) | ![Apple Silicon Telemetry & Ollama/MLX Tuning](screenshots/screenshot-system-power.png) |

- **🔥 LIVE on Product Hunt Today:** [Support MacGuardian AI & Leave Feedback on Product Hunt ↗](https://www.producthunt.com/products/macguardian-ai?launch=macguardian-ai)
- **🔌 Free Remote MCP Security Connector (`scan_mcp_config`):** `https://macguardian.baseguard402.xyz/mcp`
- **📖 Security Advisory (Invisible `U+E0001` MCP Tag Smuggling & ClickFix):** [UNICODE_MCP_POISONING_ADVISORY.md](UNICODE_MCP_POISONING_ADVISORY.md)
- **🔍 Free Client-Side MCP / Unicode (`U+E0001`) Browser Scanner (0 Bytes Uploaded):** [https://macguardian.baseguard402.xyz/#free-scanner](https://macguardian.baseguard402.xyz/#free-scanner)
- **Website, Interactive Live Preview & Pro Checkout (`29 €` / `30 USDC` Lifetime):** [https://macguardian.baseguard402.xyz](https://macguardian.baseguard402.xyz)
- **Latest Release:** [`v1.3.0` (`MacGuardian-AI-1.3.0-macOS-arm64.zip`)](https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/tag/v1.3.0)
- **SHA-256 (`v1.3.0`):** `db58d959165d5d3c1d097c3dcabafb4ea281d4588eb5041916aa36765b2d4480`

---

## Install via Homebrew (1 Line — All 4 Apple-Notarized macOS 14+ Apps)

```bash
# 1. MacGuardian AI v1.3.0 (ClickFix Clipboard Guard, Local LLM Port Shield & Apple Silicon Watts/Temp):
brew install --cask mirkoleesch-ai/macguardian/macguardian-ai

# 2. DiskSlim AI v1.2.4 (Ollama/HF Manifest Diet, Per-Project Xcode Cleaner & Magic-Byte File Recovery):
brew install --cask mirkoleesch-ai/macguardian/diskslim-ai

# 3. DictateBar AI v1.4.1 (Dynamic-Notch Voice Dictation & Translation in 13 Languages, Hold Fn to Speak):
brew install --cask mirkoleesch-ai/macguardian/dictatebar-ai

# 4. ShrinkDrop Pro v1.3.1 (100% Offline Dynamic-Notch PDF, Image & Video Compressor + GPS/EXIF Stripper):
brew install --cask mirkoleesch-ai/macguardian/shrinkdrop-pro
```

To upgrade later:
```bash
brew upgrade --cask macguardian-ai diskslim-ai dictatebar-ai shrinkdrop-pro
```

### Free open-source CLI: `mcp-unicode-guard`
Find invisible Unicode prompt injections (U+E0000 tag smuggling, BiDi, zero-width) and shell backdoors in MCP configs, Cursor rules and agent prompts — also as a GitHub Action. Source: [github.com/mirkoleesch-ai/mcp-unicode-guard](https://github.com/mirkoleesch-ai/mcp-unicode-guard)
```bash
brew install mirkoleesch-ai/macguardian/mcp-unicode-guard
mcp-unicode-guard            # scans Claude Desktop, Claude Code, Cursor, Windsurf, VS Code, Gemini & Continue configs
```

---

## What MacGuardian AI Does

1. **Unprivileged Apple Silicon Telemetry (No `sudo` Root Helper):**
   Reads CPU %, Unified Memory + compressor pressure, PMU die temperature (°C), live power draw (Watts), and Top-5 energy & network consumers directly via Mach & IOKit.
2. **AI Attack Shield & Forensics Ledger:**
   - **Local LLM Port Guard:** Detects `Ollama (:11434)`, `MLX (:8080)`, `LM Studio (:1234)`, `vLLM (:8000)`, and `OpenWebUI (:3000)` bound to `0.0.0.0` / `*:` on public Wi-Fi and locks them strictly to `127.0.0.1` in one click.
   - **MCP & Agent Config Poisoning Scanner:** Audits Claude Desktop, Cursor, and Windsurf MCP JSON configs for hidden Unicode Tag prompt-smuggling (`U+E0001..U+E007F`), BiDi overrides, and shell backdoors targeting `~/.ssh` or `.env`.
   - **100% In-RAM ClickFix & Prompt-Injection Guard:** Inspects `NSPasteboard` changes purely in local RAM (0 bytes ever leave your Mac) for obfuscated `base64 -d | zsh` droppers and fake `osascript` password stealers.
   - **Persistent Attack Log (`attack_log.json`):** Deduplicated timeline with source process/path, mitigation status, and 1-click JSON forensics export.
3. **Self-Learning Workload Profile & Zero-Telemetry Live Threat-Feed (`v1.3.0`):**
   - Learns your personal Apple Silicon CPU/Wattage baseline (AC vs. Battery via EMA), prioritizes your favorite 1-click optimizations automatically, and remembers trusted Wi-Fi environments locally.
   - Syncs new ClickFix, MCP-poisoning, and exposed AI-port signatures via a static, zero-telemetry feed (`/api/v1/macguardian/threat-feed`) so defenses stay current without manual reinstalls.
4. **Travel Hotspot Shield:**
   Ranks nearby Wi-Fi networks when away from your Home SSID (never auto-connects), checks for Evil-Twin APs, ARP spoofing, and DNS hijacking, and engages macOS Firewall + Stealth Mode.
5. **Offline Ed25519 Licensing (Zero Telemetry, No Subscription):**
   Core telemetry, manual security audits, local Ollama/MLX advisor, and a 5-day full Pro trial are **free forever** (no account). Lifetime Pro keys (`MGPRO-…`, **29 € via Apple Pay / Card / SEPA** or **30 USDC on Base**) are verified offline in `< 1 ms` using Apple `CryptoKit`.

---

## Manual Download & Checksum Verification

```bash
curl -LO https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/download/v1.3.0/MacGuardian-AI-1.3.0-macOS-arm64.zip
shasum -a 256 MacGuardian-AI-1.3.0-macOS-arm64.zip
# Expected: db58d959165d5d3c1d097c3dcabafb4ea281d4588eb5041916aa36765b2d4480
```

## Sister Utilities in This Tap (All Apple-Notarized, Native Swift/SwiftUI, Strict 100% Offline Mode)

### 2. DiskSlim AI (`v1.2.4`) — Local AI & Xcode Storage Cleaner + File Recovery
- **Website & 5-Day Free Trial (`19 €` Cleaner / `34 €` Pro+ Recovery, `-20%` with `LAUNCH20`):** [https://macguardian.baseguard402.xyz/diskslim](https://macguardian.baseguard402.xyz/diskslim)
- **Install:** `brew install --cask mirkoleesch-ai/macguardian/diskslim-ai`
- **Features:** Reference-counts `~/.ollama/models/manifests` so active & shared layers remain untouched, expands Xcode `DerivedData/<Project-Hash>` per project (keeping active `<18h` builds warm), previews every exact file path before moving to Trash, clears browser caches without losing login cookies, pre-screens external USB/SSD drives with MacGuardian AI, and recovers deleted/corrupted `JPEG`/`PNG`/`PDF` streams via Magic-Bytes (`100% Trash-safe`, never `rm -rf`).

### 3. DictateBar AI (`v1.4.1`) — Dynamic-Island-Notch Voice Dictation & 13-Language Translation
- **Website & 15 Free Starter Dictations (`6.99 €`/mo or `49 €`/yr, `-20%` with `LAUNCH20`):** [https://macguardian.baseguard402.xyz/dictatebar](https://macguardian.baseguard402.xyz/dictatebar)
- **Install:** `brew install --cask mirkoleesch-ai/macguardian/dictatebar-ai`
- **Features:** Hold `Fn` (or `⌥ Space`) to speak and dictate 4× faster into Cursor, Slack, Mail, Notion, or Terminal. Features a native 60fps MacBook Dynamic-Island-Notch waveform HUD, auto-removal of filler words, Magic Edit selected text by voice, personal tech dictionary, and offline local Ollama or optional Gemini Cloud polish. Strict Offline Mode transcribes on your Mac only and tells you if a language is not installed.

### 4. ShrinkDrop Pro (`v1.3.1`) — 100% Offline Dynamic-Notch PDF, Image & Video Compressor
- **Website & 5 Free Files (`19 €` Lifetime, `-20%` → `15.20 €` with `LAUNCH20`):** [https://macguardian.baseguard402.xyz/shrinkdrop](https://macguardian.baseguard402.xyz/shrinkdrop)
- **Install:** `brew install --cask mirkoleesch-ai/macguardian/shrinkdrop-pro`
- **Features:** Drag PDFs, PNG/JPEG/HEIC/WebP images, or MP4/MOV screen recordings into your MacBook Notch to shrink them by up to 85% locally via Apple VideoToolbox HEVC & Quartz PDF — 0 bytes ever uploaded to any cloud, plus 1-click GPS/EXIF metadata stripping.

> **🔥 All-Access 4-App Mac Suite Bundle (3 Macs):** Unlock **MacGuardian AI Pro + DiskSlim AI Pro+ Recovery + ShrinkDrop Pro + DictateBar AI Pro** across up to 3 Macs at [https://macguardian.baseguard402.xyz/dictatebar](https://macguardian.baseguard402.xyz/dictatebar) (`55.20 €` with launch code `LAUNCH20`). Every app includes a **1-click Strict 100% Offline Mode** (`Little Snitch` / `LuLu` friendly, 0 outbound connections).

---

## Issues & Feedback

Found a bug or have a new local LLM / MCP attack vector to suggest? Open an issue in this repository or visit [https://macguardian.baseguard402.xyz](https://macguardian.baseguard402.xyz).
