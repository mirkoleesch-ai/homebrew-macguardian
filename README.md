# MacGuardian AI — Official Releases & Homebrew Tap

**100% Native Swift & SwiftUI Menu Bar System Monitor, Wi-Fi Hotspot Shield & Local AI-Attack Defense for Apple Silicon Macs (`macOS 14+`, `< 25 MB RAM`, Zero Third-Party Dependencies).**

- **Website & Interactive Live Preview:** [https://macguardian.baseguard402.xyz](https://macguardian.baseguard402.xyz)
- **Latest Release:** [`v1.1.0` (`MacGuardian-AI-1.1.0-macOS-arm64.zip`)](https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/tag/v1.1.0)
- **SHA-256 (`v1.1.0`):** `bbf9aa802418aaa98058314c1c81d5a98ca76330d2456549e3b7e53dd6ccc910`

---

## Install via Homebrew (1 Line)

```bash
brew install --cask mirkoleesch-ai/macguardian/macguardian-ai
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
   - **Local LLM Port Guard:** Detects `Ollama (:11434)`, `MLX (:8080)`, and `LM Studio (:1234)` bound to `0.0.0.0` / `*:` on public Wi-Fi and locks them strictly to `127.0.0.1` in one click.
   - **MCP & Agent Config Poisoning Scanner:** Audits Claude Desktop, Cursor, and Windsurf MCP JSON configs for hidden Unicode Tag prompt-smuggling (`U+E0001..U+E007F`), BiDi overrides, and shell backdoors targeting `~/.ssh` or `.env`.
   - **100% In-RAM ClickFix & Prompt-Injection Guard:** Inspects `NSPasteboard` changes purely in local RAM (0 bytes ever leave your Mac) for obfuscated `base64 -d | zsh` droppers and fake `osascript` password stealers.
   - **Persistent Attack Log (`attack_log.json`):** Deduplicated timeline with source process/path, mitigation status, and 1-click JSON forensics export.
3. **Travel Hotspot Shield:**
   Ranks nearby Wi-Fi networks when away from your Home SSID (never auto-connects), checks for Evil-Twin APs, ARP spoofing, and DNS hijacking, and engages macOS Firewall + Stealth Mode.
4. **Offline Ed25519 Licensing (Zero Telemetry, No Subscription):**
   Core telemetry, manual security audits, local Ollama/MLX advisor, and a 14-day full Pro trial are **free forever** (no account). Lifetime Pro keys (`MGPRO-…`) are verified offline in `< 1 ms` using Apple `CryptoKit`.

---

## Manual Download & Checksum Verification

```bash
curl -LO https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/download/v1.1.0/MacGuardian-AI-1.1.0-macOS-arm64.zip
shasum -a 256 MacGuardian-AI-1.1.0-macOS-arm64.zip
# Expected: bbf9aa802418aaa98058314c1c81d5a98ca76330d2456549e3b7e53dd6ccc910
```

## Issues & Feedback

Found a bug or have a new local LLM / MCP attack vector to suggest? Open an issue in this repository or reach out at `hello@baseguard402.xyz`.
