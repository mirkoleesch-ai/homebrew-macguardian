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
- **Latest Release:** [`v1.2.5` (`MacGuardian-AI-1.2.5-macOS-arm64.zip`)](https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/tag/v1.2.5)
- **SHA-256 (`v1.2.5`):** `eb4cb00f9f576de5715689adff31b15c1368da471fa959b1347e4414309aab0b`

---

## Install via Homebrew (1 Line)

```bash
brew install --cask mirkoleesch-ai/macguardian/macguardian-ai
# Sister app — DiskSlim AI v1.2.2 (Ollama/HF Model Diet, Per-Project Xcode & Safe Browser Cache Cleaner + File Recovery):
brew install --cask mirkoleesch-ai/macguardian/diskslim-ai
```

To upgrade later:
```bash
brew upgrade --cask macguardian-ai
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
3. **Self-Learning Workload Profile & Zero-Telemetry Live Threat-Feed (`v1.2.5`):**
   - Learns your personal Apple Silicon CPU/Wattage baseline (AC vs. Battery via EMA), prioritizes your favorite 1-click optimizations automatically, and remembers trusted Wi-Fi environments locally.
   - Syncs new ClickFix, MCP-poisoning, and exposed AI-port signatures via a static, zero-telemetry feed (`/api/v1/macguardian/threat-feed`) so defenses stay current without manual reinstalls.
4. **Travel Hotspot Shield:**
   Ranks nearby Wi-Fi networks when away from your Home SSID (never auto-connects), checks for Evil-Twin APs, ARP spoofing, and DNS hijacking, and engages macOS Firewall + Stealth Mode.
5. **Offline Ed25519 Licensing (Zero Telemetry, No Subscription):**
   Core telemetry, manual security audits, local Ollama/MLX advisor, and a 5-day full Pro trial are **free forever** (no account). Lifetime Pro keys (`MGPRO-…`, **29 € via Apple Pay / Card / SEPA** or **30 USDC on Base**) are verified offline in `< 1 ms` using Apple `CryptoKit`.

---

## Manual Download & Checksum Verification

```bash
curl -LO https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/download/v1.2.5/MacGuardian-AI-1.2.5-macOS-arm64.zip
shasum -a 256 MacGuardian-AI-1.2.5-macOS-arm64.zip
# Expected: eb4cb00f9f576de5715689adff31b15c1368da471fa959b1347e4414309aab0b
```

## Sister Utility in This Tap: DiskSlim AI (v1.2.2)

- **Website, 5-Day Free Trial & Lifetime Pro (`19 €` Cleaner / `34 €` Pro+ Recovery / `49 €` 2-App Mac Power-Suite for 3 Macs):** [https://macguardian.baseguard402.xyz/diskslim](https://macguardian.baseguard402.xyz/diskslim)
- **Install:** `brew install --cask mirkoleesch-ai/macguardian/diskslim-ai`
- **Features:** Reference-counts `~/.ollama/models/manifests` so active & shared layers remain untouched, expands Xcode `DerivedData/<Project-Hash>` per project (keeping active `<18h` builds warm), previews every exact file path before moving to Trash, clears browser caches without losing login cookies, pre-screens external USB/SSD drives with MacGuardian AI, and recovers deleted/corrupted `JPEG`/`PNG`/`PDF` streams via Magic-Bytes (`100% Trash-safe`, never `rm -rf`).

---

## Issues & Feedback

Found a bug or have a new local LLM / MCP attack vector to suggest? Open an issue in this repository or visit [https://macguardian.baseguard402.xyz](https://macguardian.baseguard402.xyz).
