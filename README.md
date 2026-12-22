# Monipix Official Plugins & Skills for OpenAI Codex, Claude Code, Cursor & MCP Agents

Official declarative **Codex Plugins** (`.codex-plugin/plugin.json`), **Agent Skills** (`SKILL.md` + `agents/openai.yaml`), and **Remote MCP Configurations** (`.mcp.json`) for [Monipix](https://monipix.com/?utm_source=codex&utm_medium=github_docs&utm_campaign=codex_plugins_repo) — organized into **5 developer and creator packs (25 live production plugins)**.

Generate self-contained **glTF 2.0 (`.glb`) 3D models**, **4K/1080p audio-native AI videos** (`Kling 4.5`, `Seedance 2.5`, `Veo 3.1`, `HappyWan`, `Grok Imagine Video`), **4K RGBA transparent PNGs & layered SVGs** (`Nano Banana 3`, `Nano Banana Pro`, `Midjourney`, `App Icon Maker`, `Image Vectorizer`), **studio music & denoised voice audio** (`Mureka V9.5`, `ACE Music`, `Audio Enhancer`, `OmniHuman 2`), and **16K image upscales / PDF & media conversions** directly inside your coding workspace without switching tabs or managing local API keys.

- **Zero Secrets on Disk**: Every plugin connects over HTTPS Streamable MCP (`https://mcp-*.monipix.com/mcp` / `https://*.plugins.monipix.com/mcp`) using **OAuth 2.1 PKCE + Dynamic Client Registration (DCR)**.
- **Safe Two-Step Execution**: Read-only `quote_*` tools preview parameters and return an encrypted quote token first; generation only starts when `confirm_charge: true` is explicitly passed.
- **Cross-Agent Compatible**: Native `.agents/plugins/marketplace.json` for **OpenAI Codex Desktop & CLI**, plus portable `SKILL.md` + `.mcp.json` bundles for **Claude Code**, **Cursor**, **Google Antigravity**, and any MCP `2025-06-18` agent.

---

## 30-Second Quickstart

### Option 1: OpenAI Codex Desktop & CLI Marketplace (Recommended)

Register `monipix/codex-plugins` directly as a Codex plugin marketplace source:

```bash
# 1. Add the official Monipix marketplace to Codex
codex plugin marketplace add monipix/codex-plugins

# 2. Browse all 25 available Monipix plugins
codex plugin list

# 3. Install flagship plugins by pack (OAuth 2.1 connects automatically on first use)
codex plugin add monipix-color-picker@monipix      # Tripo 3D (.glb 3D meshes)
codex plugin add monipix-cmyk-to-rgb@monipix       # Seed3D 3.0 (4K/8K PBR .glb + project importer)
codex plugin add monipix-badge-maker@monipix       # Kling 4.5 (3-45s AI video)
codex plugin add monipix-seedance-2-5@monipix      # Seedance 2.5 (4-30s up to 4K AI video)
codex plugin add monipix-coat-of-arms@monipix      # Nano Banana 3 (4K, RGBA PNG & SVG)
codex plugin add monipix-sticker-maker@monipix     # Mureka V9.5 (2-5 min AI songs & BGM)
codex plugin add monipix-image-upscaler@monipix    # 2K-16K Super-Resolution Upscaler
```

In **Codex Desktop**, you can also add `https://github.com/monipix/codex-plugins` under **Plugins → Marketplaces** and toggle any of the 25 plugins on with one click.

---

### Option 2: One-Line `SKILL.md` + `.mcp.json` Pack Installer

Install all 25 skills (or a single developer pack: `3d`, `video`, `web`, `audio`, `media`) cleanly into `~/.codex/skills/` (or any custom `--target` directory for Claude Code / Cursor):

```bash
# Install all 25 Monipix skills into ~/.codex/skills/
curl -fsSL https://raw.githubusercontent.com/monipix/codex-plugins/main/scripts/install-skills.sh | bash

# Install only the 3D & Game Assets Pack
curl -fsSL https://raw.githubusercontent.com/monipix/codex-plugins/main/scripts/install-skills.sh | bash -s -- --pack 3d
```

Or clone locally to inspect manifests and preview with `--dry-run` first:

```bash
git clone https://github.com/monipix/codex-plugins.git
cd codex-plugins

# List all 5 packs and 25 plugins
./scripts/install-skills.sh --list

# Preview installation without touching disk
./scripts/install-skills.sh --pack 3d --dry-run

# Install a specific pack (3d | video | web | audio | media | all)
./scripts/install-skills.sh --pack web

# Install into Claude Code or Cursor skills directory
./scripts/install-skills.sh --pack all --target "$HOME/.claude/skills"
```

---

### Option 3: OAuth 2.1 First-Connect & Account Management

1. **First Tool Call → Automatic Browser OAuth**: No `.env` tokens or static API keys are needed. The first time your agent invokes a Monipix MCP tool, Codex / Claude Code / Cursor opens a secure OAuth 2.1 PKCE consent screen in your browser.
2. **Unified Workspace Balance**: Connected plugins share the same account and asset history as the [Monipix Web Studio](https://monipix.com/?utm_source=codex&utm_medium=github_docs&utm_campaign=codex_plugins_repo).
3. **Account & Credits Dashboard**: Check your connected account allowance, usage history, or manage credits anytime at [**monipix.com/my-credits**](https://monipix.com/my-credits?utm_source=codex&utm_medium=github_docs&utm_campaign=codex_plugins_repo).

---

## The 5 Developer & Creator Packs

| Pack ID (`--pack`) | Developer Pack | Included Plugins (`5` per Pack) | Web Studio Directory |
| :--- | :--- | :--- | :--- |
| **`3d`** | **Monipix 3D & Game Assets Pack** | `Tripo 3D`, `Seed3D`, `Image to 3D`, `Pixel Art Maker`, `Fantasy Map Maker` | [Explore 3D & Game Tools ↗](https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=pack_3d_game) |
| **`video`** | **Monipix Video Studio Pack** | `Kling 4.5`, `Seedance 2.5`, `Veo 3.1`, `HappyWan`, `Grok Imagine Video` | [Explore Video Studio Tools ↗](https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=pack_video_studio) |
| **`web`** | **Monipix Web & App Launch Pack** | `Nano Banana 3`, `Nano Banana Pro`, `Midjourney`, `App Icon Maker`, `Image Vectorizer` | [Explore Web & Launch Tools ↗](https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=pack_web_launch) |
| **`audio`** | **Monipix Audio & Voice Pack** | `Mureka V9.5`, `ACE Music`, `Audio Enhancer`, `Audio Joiner`, `OmniHuman 2` | [Explore Audio & Voice Tools ↗](https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=pack_audio_voice) |
| **`media`** | **Monipix Media & PDF Utilities** | `AI Image Upscaler`, `YouTube Banner`, `WebP to JPG`, `SVG Optimizer`, `Merge PDF` | [Explore Media & PDF Tools ↗](https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=pack_media_pdf) |

---

## Complete 5-Pack × 25-Plugin Capability Matrix

### 1. Monipix 3D & Game Assets Pack (`--pack 3d`)

Web Studio: [monipix.com/tools (3D & Game Assets)](https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=pack_3d_game)

| Pack | Plugin Name | Slug (`./plugins/<slug>`) | Remote MCP Endpoint | Primary Developer Use Case | Output Formats |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `3d` | **Tripo 3D by Monipix** | `monipix-color-picker` | `https://mcp-color-picker.monipix.com/mcp` | Text-to-3D and 1–4 multiview photo reconstruction into Clay, PBR, or PBR HD meshes (`20K`–`1.5M` faces) for Three.js, WebGL, Unity, and Godot | `.glb` |
| `3d` | **Seed3D by Monipix** | `monipix-cmyk-to-rgb` | `https://mcp-cmyk-to-rgb.monipix.com/mcp` | 1–6 view 4K/8K PBR 3D mesh reconstruction (`300K`–`2.5M` faces) with Three.js / WebGL / Godot workspace integration rules | `.glb`, `.png`, `.jpg` |
| `3d` | **Image to 3D by Monipix** | `monipix-id-card-maker` | `https://mcp-id-card-maker.monipix.com/mcp` | Single object photo or concept sketch to self-contained glTF 2.0 `.glb` mesh or studio CGI render for web and game engines | `.glb`, `.png`, `.jpg` |
| `3d` | **Pixel Art Maker by Monipix** | `monipix-pixel-art-maker` | `https://mcp-pixel-art-maker.monipix.com/mcp` | Crisp 8-bit, 16-bit, and 32-bit game character sprites, isometric tilesets, inventory icons, and retro arcade backgrounds | `.png`, `.webp` |
| `3d` | **Fantasy Map Maker by Monipix** | `monipix-fantasy-map-maker` | `https://mcp-fantasy-map-maker.monipix.com/mcp` | Top-down RPG world maps, dungeon layouts, battlemaps, and parchment overworld assets for tabletop and indie game projects | `.png`, `.jpg` |

### 2. Monipix Video Studio Pack (`--pack video`)

Web Studio: [monipix.com/tools (Video Studio)](https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=pack_video_studio)

| Pack | Plugin Name | Slug (`./plugins/<slug>`) | Remote MCP Endpoint | Primary Developer Use Case | Output Formats |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `video` | **Kling 4.5 by Monipix** | `monipix-badge-maker` | `https://mcp-badge-maker.monipix.com/mcp` | Long-take `3–45s` cinematic hero background loops, product motion shots, and start/end-frame interpolated videos with native audio | `.mp4` |
| `video` | **Seedance 2.5 by Monipix** | `monipix-seedance-2-5` | `https://mcp-seedance-2-5.monipix.com/mcp` | High-throughput `4–30s` audio-native text-to-video and image-to-video generation up to `4K` across Seedance 2.5 & Flash | `.mp4` |
| `video` | **Veo 3.1 by Monipix** | `monipix-dpi-converter` | `https://mcp-dpi-converter.monipix.com/mcp` | Photorealistic `4–8s` `720p`/`1080p` landing-page hero clips and commercial b-roll with synchronized ambient audio & dialogue | `.mp4` |
| `video` | **HappyWan by Monipix** | `monipix-portrait-generator` | `https://mcp-portrait-generator.monipix.com/mcp` | Flexible `2–45s` `480p`–`1080p` stylized and realistic motion clips from text prompts or local project reference images | `.mp4` |
| `video` | **Grok Imagine Video by Monipix** | `monipix-pattern-maker` | `https://mcp-pattern-maker.monipix.com/mcp` | Rapid `1–15s` `1080p` UI motion prototypes, social launch teasers, and video clip extensions | `.mp4` |

### 3. Monipix Web & App Launch Pack (`--pack web`)

Web Studio: [monipix.com/tools (Web & App Launch)](https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=pack_web_launch)

| Pack | Plugin Name | Slug (`./plugins/<slug>`) | Remote MCP Endpoint | Primary Developer Use Case | Output Formats |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `web` | **Nano Banana 3 by Monipix** | `monipix-coat-of-arms` | `https://mcp-coat-of-arms.monipix.com/mcp` | Ship complete web launch visuals: `1K–4K` hero art, native RGBA transparent PNG cutouts, editable layered SVGs, and multi-image edits | `.png`, `.svg`, `.jpg` |
| `web` | **Nano Banana Pro by Monipix** | `monipix-ticket-maker` | `https://mcp-ticket-maker.monipix.com/mcp` | Typography-accurate `1K–4K` OpenGraph social cards, editorial hero illustrations, and feature announcement graphics | `.png`, `.jpg`, `.webp` |
| `web` | **Midjourney by Monipix** | `monipix-tiff-to-jpg` | `https://mcp-tiff-to-jpg.monipix.com/mcp` | Aesthetic concept exploration with Midjourney V9 4-up grids, targeted variations, and `2K` upscaled key art | `.png`, `.jpg` |
| `web` | **App Icon Maker by Monipix** | `monipix-app-icon-maker` | `https://mcp-app-icon-maker.monipix.com/mcp` | Centered `1:1` iOS, Android, macOS, and PWA launcher icons across minimal flat, 3D clay, and glassmorphism styles | `.png` |
| `web` | **Image Vectorizer by Monipix** | `monipix-image-vectorizer` | `https://mcp-image-vectorizer.monipix.com/mcp` | Trace raster PNG/JPG/WebP logos, badges, and UI illustrations into clean multi-layer scalable SVG vector paths | `.svg` |

### 4. Monipix Audio & Voice Pack (`--pack audio`)

Web Studio: [monipix.com/tools (Audio & Voice)](https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=pack_audio_voice)

| Pack | Plugin Name | Slug (`./plugins/<slug>`) | Remote MCP Endpoint | Primary Developer Use Case | Output Formats |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `audio` | **Mureka V9.5 by Monipix** | `monipix-sticker-maker` | `https://sticker-maker.plugins.monipix.com/mcp` | Compose full `2–5 min` original vocal songs or loopable instrumental background soundtracks for games, apps, and product demos | `.mp3`, `.wav` |
| `audio` | **ACE Music by Monipix** | `monipix-ico-converter` | `https://mcp-ico-converter.monipix.com/mcp` | Fast `30–240s` studio instrumentals and lyric tracks with genre tags and reproducible seeds for trailers and onboarding flows | `.mp3`, `.wav` |
| `audio` | **Monipix: Audio Enhancer** | `monipix-audio-enhancer` | `https://audio-enhancer.plugins.monipix.com/mcp` | Spectral noise reduction, dynamic voice leveling, and EBU R128 loudness normalization for screencasts, podcasts, and voiceovers | `.mp3`, `.wav`, `.m4a`, `.flac` |
| `audio` | **Monipix: Audio Joiner** | `monipix-audio-joiner` | `https://audio-joiner.plugins.monipix.com/mcp` | Stitch `2–6` local or remote audio stems into a single normalized soundtrack with optional smooth crossfades | `.mp3`, `.wav`, `.m4a`, `.flac` |
| `audio` | **OmniHuman 2 by Monipix** | `monipix-ai-commercial` | `https://mcp-ai-commercial.monipix.com/mcp` | Turn a single presenter portrait plus recorded voice audio into a lip-synced talking walkthrough or product onboarding video | `.mp4` |

### 5. Monipix Media & PDF Utilities (`--pack media`)

Web Studio: [monipix.com/tools (Media & PDF Utilities)](https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=pack_media_pdf)

| Pack | Plugin Name | Slug (`./plugins/<slug>`) | Remote MCP Endpoint | Primary Developer Use Case | Output Formats |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `media` | **Monipix AI Image Upscaler** | `monipix-image-upscaler` | `https://image-upscaler.plugins.monipix.com/mcp` | Pixel-preserving `2x` (`2K`), `4x` (`4K`), `8x` (`8K`), and `16x` (`16K`) super-resolution for repository assets, Retina UI art, and print | `.png`, `.jpg`, `.webp` |
| `media` | **YouTube Banner by Monipix** | `monipix-youtube-banner` | `https://mcp-youtube-banner.monipix.com/mcp` | Safe-zone `16:9` widescreen channel banners and release headers legible across desktop, TV, and mobile viewports | `.png`, `.jpg` |
| `media` | **Monipix: WebP to JPG** | `monipix-webp-to-jpg` | `https://webp-to-jpg.plugins.monipix.com/mcp` | Deterministic WebP conversion to lossless RGBA PNG or quality-tuned JPG with optional max-width resizing | `.jpg`, `.png` |
| `media` | **SVG Optimizer by Monipix** | `monipix-svg-optimizer` | `https://mcp-svg-optimizer.monipix.com/mcp` | Minify inline and bundle SVGs by rounding path coordinates, stripping editor metadata, and preserving clean `viewBox` geometry | `.svg` |
| `media` | **Monipix: Merge PDF** | `monipix-merge-pdf` | `https://merge-pdf.plugins.monipix.com/mcp` | Combine `2–20` PDF specs, invoices, or release docs in custom order with selective page-range extraction (`1-3,5`) | `.pdf` |

---

## Using Remote MCP Directly in Claude Code, Cursor & MCP Clients

Every plugin endpoint speaks standard **MCP Streamable HTTP (`2025-06-18`)** with RFC 8414 / RFC 9728 OAuth 2.1 discovery:

```bash
# Claude Code — connect any Monipix remote MCP server directly
claude mcp add --transport http monipix-tripo-3d https://mcp-color-picker.monipix.com/mcp
claude mcp add --transport http monipix-kling-4-5 https://mcp-badge-maker.monipix.com/mcp
claude mcp add --transport http monipix-nano-banana-3 https://mcp-coat-of-arms.monipix.com/mcp
```

Or add any server from `plugins/<slug>/.mcp.json` to `.cursor/mcp.json`:

```json
{
  "mcpServers": {
    "monipix-tripo-3d": {
      "url": "https://mcp-color-picker.monipix.com/mcp"
    },
    "monipix-kling-4-5": {
      "url": "https://mcp-badge-maker.monipix.com/mcp"
    }
  }
}
```

### Local Workspace File Uploads & 3D `.glb` Project Workflows

- **Local Disk & Remote Asset Uploads**: Supported file-processing and 3D/media plugins expose `prepare_file_upload` for single-use presigned local file `PUT`s in CLI workspaces, while all upload-enabled plugins accept public HTTPS URLs or chat attachments via `upload_*` / `import_*` tools without exposing credentials.
- **Self-Contained glTF 2.0 (`.glb`) Delivery**: `Tripo 3D`, `Seed3D`, and `Image to 3D` deliver self-contained binary `.glb` meshes ready to save directly into `public/models/*.glb` for Three.js `GLTFLoader`, React Three Fiber `useGLTF`, Godot, Unity, or Blender workflows.

---

## Repository Layout

```text
codex-plugins/
├── .agents/
│   └── plugins/
│       └── marketplace.json      # Native OpenAI Codex Desktop & CLI marketplace manifest (25 plugins)
├── marketplace.json              # Root mirror of marketplace.json for top-level discovery
├── plugins/
│   └── monipix-<slug>/
│       ├── .codex-plugin/
│       │   └── plugin.json       # Declarative plugin manifest & interface metadata
│       ├── .mcp.json             # Streamable HTTP Remote MCP + OAuth 2.1 DCR endpoints
│       ├── assets/               # Light & dark composer icons and square logos
│       └── skills/
│           └── <skill-dir>/
│               ├── SKILL.md      # Agent workflow rules, tool sequence & prompt-injection guardrails
│               └── agents/
│                   └── openai.yaml
├── scripts/
│   └── install-skills.sh         # Zero-eval POSIX/Bash pack installer (--list, --pack, --target, --dry-run)
└── LICENSE                       # MIT License (declarative manifests & installer scripts)
```

---

## Links & Support

- **Monipix Web Studio**: [monipix.com](https://monipix.com/?utm_source=codex&utm_medium=github_docs&utm_campaign=codex_plugins_repo)
- **Account & Credits Management**: [monipix.com/my-credits](https://monipix.com/my-credits?utm_source=codex&utm_medium=github_docs&utm_campaign=codex_plugins_repo)
- **All AI Tools Directory**: [monipix.com/tools](https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=codex_plugins_repo)
- **Support**: [monipix.com/contact](https://monipix.com/contact?utm_source=codex&utm_medium=github_docs&utm_campaign=codex_plugins_repo)
- **Privacy Policy**: [monipix.com/privacy-policy](https://monipix.com/privacy-policy?utm_source=codex&utm_medium=github_docs&utm_campaign=codex_plugins_repo)
- **Terms of Service**: [monipix.com/terms-of-service](https://monipix.com/terms-of-service?utm_source=codex&utm_medium=github_docs&utm_campaign=codex_plugins_repo)

## License

Declarative plugin manifests, `SKILL.md` workflow instructions, and installer scripts in this repository are released under the [MIT License](./LICENSE) (Copyright SailorFlow LLC / Monipix). Remote MCP endpoints and media generation services are operated by SailorFlow LLC and governed by the [Monipix Terms of Service](https://monipix.com/terms-of-service?utm_source=codex&utm_medium=github_docs&utm_campaign=codex_plugins_repo).
