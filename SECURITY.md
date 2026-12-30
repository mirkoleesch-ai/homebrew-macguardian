# Security Policy — MacGuardian AI & Apple-Notarized Mac AI Suite

## Supported Versions

| App | Latest Version | Apple-Notarized & Stapled | Strict 100% Offline Mode |
| :--- | :---: | :---: | :---: |
| **MacGuardian AI** | `1.2.5` | ✅ (`4VKWJR32NK`) | ✅ (`0` network calls) |
| **DiskSlim AI** | `1.2.2` | ✅ (`4VKWJR32NK`) | ✅ (`0` network calls) |
| **DictateBar AI** | `1.4.0` | ✅ (`4VKWJR32NK`) | ✅ (`0` network calls) |
| **ShrinkDrop Pro** | `1.3.0` | ✅ (`4VKWJR32NK`) | ✅ (`0` network calls) |

## Safety, Privacy & Verification Guarantees

1. **Zero Root Daemons & Zero User Telemetry:**
   - **MacGuardian AI** inspects `NSPasteboard` ClickFix payloads, local LLM ports (`:11434`, `:8080`, `:1234`, `:8000`), and Claude/Cursor/Windsurf MCP configs (`U+E0001..U+E007F` Unicode Tag smuggling) strictly in local RAM (0 bytes of clipboard or file content ever leave your Mac).
   - **DiskSlim AI** moves items exclusively via macOS `Trash` (`FileManager.trashItem` — never `rm -rf`) and reference-counts `~/.ollama/models/manifests` before flagging orphaned blobs.
   - **ShrinkDrop Pro** compresses PDFs, images, and videos 100% locally via Apple Silicon VideoToolbox & Quartz.
2. **1-Click Strict 100% Offline Mode (`Little Snitch` / `LuLu` Safe):**
   Direct-download builds fetch only static read-only signature/promo JSON feeds (`0` bytes of user telemetry). Toggling **"🔒 Strict 100% Offline Mode"** in any app's Settings disables all outbound network calls completely while offline Ed25519 licenses (`MGPRO-…`, `DSPRO-…`, `DSREC-…`, `SDPRO-…`) verify locally in `< 1 ms` via Apple `CryptoKit`.
3. **SHA-256 Checksums:**
   Every release archive in `Casks/*.rb`, GitHub Releases, and `https://macguardian.baseguard402.xyz` is paired with a public `.sha256` digest.

## Reporting a Vulnerability

Please report security vulnerabilities privately to **hello@baseguard402.xyz** (Founder: Mirko Leesch). We respond within 48 hours.
