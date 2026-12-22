#!/usr/bin/env bash
# Monipix Official Codex Plugins & Agent Skills Installer
# Repository: https://github.com/monipix/codex-plugins
# License: MIT (Copyright SailorFlow LLC / Monipix)

set -euo pipefail

REPO_SLUG="monipix/codex-plugins"
REPO_TARBALL_URL="https://codeload.github.com/${REPO_SLUG}/tar.gz/refs/heads/main"
REPO_GIT_URL="https://github.com/${REPO_SLUG}.git"

ACCOUNT_URL="https://monipix.com/my-credits?utm_source=codex&utm_medium=github_docs&utm_campaign=codex_plugins_repo"
STUDIO_URL="https://monipix.com/?utm_source=codex&utm_medium=github_docs&utm_campaign=codex_plugins_repo"

# Format: pack_short|pack_campaign|pack_title|plugin_slug|skill_dir|display_name|mcp_url
CATALOG=(
  "3d|pack_3d_game|Monipix 3D & Game Assets Pack|monipix-color-picker|color-picker|Tripo 3D by Monipix|https://mcp-color-picker.monipix.com/mcp"
  "3d|pack_3d_game|Monipix 3D & Game Assets Pack|monipix-cmyk-to-rgb|cmyk-to-rgb|Seed3D by Monipix|https://mcp-cmyk-to-rgb.monipix.com/mcp"
  "3d|pack_3d_game|Monipix 3D & Game Assets Pack|monipix-id-card-maker|id-card-maker|Image to 3D by Monipix|https://mcp-id-card-maker.monipix.com/mcp"
  "3d|pack_3d_game|Monipix 3D & Game Assets Pack|monipix-pixel-art-maker|pixel-art-maker|Pixel Art Maker by Monipix|https://mcp-pixel-art-maker.monipix.com/mcp"
  "3d|pack_3d_game|Monipix 3D & Game Assets Pack|monipix-fantasy-map-maker|fantasy-map-maker|Fantasy Map Maker by Monipix|https://mcp-fantasy-map-maker.monipix.com/mcp"
  "video|pack_video_studio|Monipix Video Studio Pack|monipix-badge-maker|kling-4-5|Kling 4.5 by Monipix|https://mcp-badge-maker.monipix.com/mcp"
  "video|pack_video_studio|Monipix Video Studio Pack|monipix-seedance-2-5|seedance-2-5|Seedance 2.5 by Monipix|https://mcp-seedance-2-5.monipix.com/mcp"
  "video|pack_video_studio|Monipix Video Studio Pack|monipix-dpi-converter|dpi-converter|Veo 3.1 by Monipix|https://mcp-dpi-converter.monipix.com/mcp"
  "video|pack_video_studio|Monipix Video Studio Pack|monipix-portrait-generator|happywan|HappyWan by Monipix|https://mcp-portrait-generator.monipix.com/mcp"
  "video|pack_video_studio|Monipix Video Studio Pack|monipix-pattern-maker|grok-imagine-video|Grok Imagine Video by Monipix|https://mcp-pattern-maker.monipix.com/mcp"
  "web|pack_web_launch|Monipix Web & App Launch Pack|monipix-coat-of-arms|coat-of-arms|Nano Banana 3 by Monipix|https://mcp-coat-of-arms.monipix.com/mcp"
  "web|pack_web_launch|Monipix Web & App Launch Pack|monipix-ticket-maker|ticket-maker|Nano Banana Pro by Monipix|https://mcp-ticket-maker.monipix.com/mcp"
  "web|pack_web_launch|Monipix Web & App Launch Pack|monipix-tiff-to-jpg|tiff-to-jpg|Midjourney by Monipix|https://mcp-tiff-to-jpg.monipix.com/mcp"
  "web|pack_web_launch|Monipix Web & App Launch Pack|monipix-app-icon-maker|app-icon-maker|App Icon Maker by Monipix|https://mcp-app-icon-maker.monipix.com/mcp"
  "web|pack_web_launch|Monipix Web & App Launch Pack|monipix-image-vectorizer|image-vectorizer|Image Vectorizer by Monipix|https://mcp-image-vectorizer.monipix.com/mcp"
  "audio|pack_audio_voice|Monipix Audio & Voice Pack|monipix-sticker-maker|sticker-maker|Mureka V9.5 by Monipix|https://sticker-maker.plugins.monipix.com/mcp"
  "audio|pack_audio_voice|Monipix Audio & Voice Pack|monipix-ico-converter|ico-converter|ACE Music by Monipix|https://mcp-ico-converter.monipix.com/mcp"
  "audio|pack_audio_voice|Monipix Audio & Voice Pack|monipix-audio-enhancer|audio-enhancer|Monipix: Audio Enhancer|https://audio-enhancer.plugins.monipix.com/mcp"
  "audio|pack_audio_voice|Monipix Audio & Voice Pack|monipix-audio-joiner|audio-joiner|Monipix: Audio Joiner|https://audio-joiner.plugins.monipix.com/mcp"
  "audio|pack_audio_voice|Monipix Audio & Voice Pack|monipix-ai-commercial|ai-commercial|OmniHuman 2 by Monipix|https://mcp-ai-commercial.monipix.com/mcp"
  "media|pack_media_pdf|Monipix Media & PDF Utilities|monipix-image-upscaler|image-upscaler|Monipix AI Image Upscaler|https://image-upscaler.plugins.monipix.com/mcp"
  "media|pack_media_pdf|Monipix Media & PDF Utilities|monipix-youtube-banner|youtube-banner|YouTube Banner by Monipix|https://mcp-youtube-banner.monipix.com/mcp"
  "media|pack_media_pdf|Monipix Media & PDF Utilities|monipix-webp-to-jpg|webp-to-jpg|Monipix: WebP to JPG|https://webp-to-jpg.plugins.monipix.com/mcp"
  "media|pack_media_pdf|Monipix Media & PDF Utilities|monipix-svg-optimizer|svg-optimizer|SVG Optimizer by Monipix|https://mcp-svg-optimizer.monipix.com/mcp"
  "media|pack_media_pdf|Monipix Media & PDF Utilities|monipix-merge-pdf|merge-pdf|Monipix: Merge PDF|https://merge-pdf.plugins.monipix.com/mcp"
)

usage() {
  cat <<EOF
Monipix Official Plugins & Skills Installer (25 Plugins across 5 Packs)

Usage:
  ./scripts/install-skills.sh [options]

Options:
  --list                List all 5 developer packs and 25 official Monipix plugins
  --pack <name|all>     Pack to install: 3d, video, web, audio, media, or all (default: all)
  --target <dir>        Destination skills directory (default: \${CODEX_HOME:-\$HOME/.codex}/skills)
  --force               Overwrite an existing destination skill folder even if not marked as Monipix
  --dry-run             Print planned installation steps without writing files
  -h, --help            Show this help message

Examples:
  ./scripts/install-skills.sh --list
  ./scripts/install-skills.sh --pack 3d --dry-run
  ./scripts/install-skills.sh --pack all
  ./scripts/install-skills.sh --pack video --target "\$HOME/.claude/skills"

Account & Web Studio:
  Account / Credits: ${ACCOUNT_URL}
  Web Studio Home:   ${STUDIO_URL}
EOF
}

normalize_pack() {
  local raw="$1"
  case "${raw}" in
    3d|pack_3d_game) printf '%s' "3d" ;;
    video|pack_video_studio) printf '%s' "video" ;;
    web|pack_web_launch) printf '%s' "web" ;;
    audio|pack_audio_voice) printf '%s' "audio" ;;
    media|pack_media_pdf) printf '%s' "media" ;;
    all) printf '%s' "all" ;;
    *)
      printf 'Error: unknown pack "%s" (expected: 3d, video, web, audio, media, or all)\n' "${raw}" >&2
      exit 1
      ;;
  esac
}

pack_campaign_for() {
  local short="$1"
  case "${short}" in
    3d) printf '%s' "pack_3d_game" ;;
    video) printf '%s' "pack_video_studio" ;;
    web) printf '%s' "pack_web_launch" ;;
    audio) printf '%s' "pack_audio_voice" ;;
    media) printf '%s' "pack_media_pdf" ;;
    *) printf '%s' "codex_plugins_repo" ;;
  esac
}

validate_target_dir() {
  local raw="$1"
  if [[ -z "${raw}" || -z "${raw//[[:space:]]/}" ]]; then
    printf 'Error: --target directory cannot be empty or whitespace-only\n' >&2
    exit 1
  fi
  if [[ "${raw}" == -* ]]; then
    printf 'Error: --target directory "%s" must not start with "-"\n' "${raw}" >&2
    exit 1
  fi

  local trimmed="${raw}"
  while [[ "${trimmed}" != "/" && "${trimmed}" == */ ]]; do
    trimmed="${trimmed%/}"
  done

  local home_trimmed="${HOME:-}"
  while [[ -n "${home_trimmed}" && "${home_trimmed}" != "/" && "${home_trimmed}" == */ ]]; do
    home_trimmed="${home_trimmed%/}"
  done

  if [[ "${trimmed}" == "/" || "${trimmed}" == "." || "${trimmed}" == ".." ]]; then
    printf 'Error: refusing unsafe --target directory "%s"\n' "${raw}" >&2
    exit 1
  fi
  if [[ -n "${home_trimmed}" && "${trimmed}" == "${home_trimmed}" ]]; then
    printf 'Error: refusing to use HOME ("%s") directly as --target; use "%s/.codex/skills" instead\n' "${raw}" "${home_trimmed}" >&2
    exit 1
  fi

  if [[ -d "${trimmed}" ]]; then
    local resolved_target
    resolved_target="$(CDPATH="" cd -P -- "${trimmed}" && pwd)"
    local resolved_home=""
    if [[ -n "${home_trimmed}" && -d "${home_trimmed}" ]]; then
      resolved_home="$(CDPATH="" cd -P -- "${home_trimmed}" && pwd)"
    fi
    if [[ "${resolved_target}" == "/" || ( -n "${resolved_home}" && "${resolved_target}" == "${resolved_home}" ) ]]; then
      printf 'Error: refusing unsafe resolved --target directory "%s"\n' "${resolved_target}" >&2
      exit 1
    fi
  fi
}

is_verified_monipix_skill_dir() {
  local dir_path="$1"
  if [[ -L "${dir_path}" || ! -d "${dir_path}" ]]; then
    return 1
  fi
  if [[ ! -f "${dir_path}/.mcp.json" || ! -f "${dir_path}/SKILL.md" ]]; then
    return 1
  fi
  if ! grep -Eq 'https://[a-z0-9.-]*monipix\.com/mcp' -- "${dir_path}/.mcp.json"; then
    return 1
  fi
  if ! grep -qi 'monipix' -- "${dir_path}/SKILL.md"; then
    return 1
  fi
  return 0
}

print_list() {
  local current_pack=""
  local entry p_short p_camp p_title slug sdir dname mcp_url

  printf 'Monipix Official Codex Plugins & Skills (%s plugins)\n' "${#CATALOG[@]}"
  printf '===========================================================\n'
  for entry in "${CATALOG[@]}"; do
    IFS='|' read -r p_short p_camp p_title slug sdir dname mcp_url <<<"${entry}"
    if [[ "${p_short}" != "${current_pack}" ]]; then
      current_pack="${p_short}"
      printf '\n[%s] %s\n' "${p_short}" "${p_title}"
      printf '  Web Tools: https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=%s\n' "${p_camp}"
    fi
    printf '  - %-28s  %-26s  (skill: monipix-%-18s)  %s\n' "${dname}" "${slug}" "${sdir}" "${mcp_url}"
  done
  printf '\nManage your Monipix account & credits:\n  %s\n' "${ACCOUNT_URL}"
}

PACK="all"
DEFAULT_CODEX_HOME="${CODEX_HOME:-${HOME}/.codex}"
TARGET_DIR="${DEFAULT_CODEX_HOME}/skills"
DRY_RUN=0
LIST_ONLY=0
FORCE=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --list)
      LIST_ONLY=1
      shift
      ;;
    --pack)
      if [[ $# -lt 2 ]]; then
        printf 'Error: --pack requires an argument (3d|video|web|audio|media|all)\n' >&2
        exit 1
      fi
      PACK="$(normalize_pack "$2")"
      shift 2
      ;;
    --pack=*)
      PACK="$(normalize_pack "${1#*=}")"
      shift
      ;;
    --target)
      if [[ $# -lt 2 ]]; then
        printf 'Error: --target requires a directory path\n' >&2
        exit 1
      fi
      TARGET_DIR="$2"
      shift 2
      ;;
    --target=*)
      TARGET_DIR="${1#*=}"
      shift
      ;;
    --force)
      FORCE=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'Error: unknown option "%s"\n\n' "$1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ "${LIST_ONLY}" -eq 1 ]]; then
  print_list
  exit 0
fi

validate_target_dir "${TARGET_DIR}"

TMP_STAGING=""
REPO_ROOT=""

cleanup() {
  if [[ -n "${TMP_STAGING}" && -d "${TMP_STAGING}" ]]; then
    rm -rf -- "${TMP_STAGING}"
  fi
}
trap cleanup EXIT

# Runs in parent shell scope so TMP_STAGING is preserved for cleanup trap on EXIT.
resolve_repo_root() {
  local script_path="${BASH_SOURCE[0]:-}"
  if [[ -n "${script_path}" && -f "${script_path}" ]]; then
    local script_parent
    script_parent="$(dirname -- "${script_path}")"
    local script_dir
    script_dir="$(CDPATH="" cd -P -- "${script_parent}" && pwd)"
    local candidate_root
    candidate_root="$(CDPATH="" cd -P -- "${script_dir}/.." && pwd)"
    if [[ -d "${candidate_root}/plugins" && -f "${candidate_root}/.agents/plugins/marketplace.json" ]]; then
      REPO_ROOT="${candidate_root}"
      return 0
    fi
  fi

  if [[ -d "./plugins" && -f "./.agents/plugins/marketplace.json" ]]; then
    REPO_ROOT="$(pwd)"
    return 0
  fi

  TMP_STAGING="$(mktemp -d "${TMPDIR:-/tmp}/monipix-codex-plugins.XXXXXX")"
  printf 'Downloading %s snapshot...\n' "${REPO_SLUG}" >&2
  if command -v curl >/dev/null 2>&1 && command -v tar >/dev/null 2>&1; then
    if curl -fsSL -- "${REPO_TARBALL_URL}" | tar -xz -C "${TMP_STAGING}"; then
      local extracted=""
      local candidate
      for candidate in "${TMP_STAGING}"/*; do
        if [[ -d "${candidate}" ]]; then
          extracted="${candidate}"
          break
        fi
      done
      if [[ -n "${extracted}" && -d "${extracted}/plugins" ]]; then
        REPO_ROOT="${extracted}"
        return 0
      fi
    fi
  fi

  if command -v git >/dev/null 2>&1; then
    if git clone --depth 1 -- "${REPO_GIT_URL}" "${TMP_STAGING}/repo" >/dev/null 2>&1; then
      REPO_ROOT="${TMP_STAGING}/repo"
      return 0
    fi
  fi

  printf 'Error: unable to locate local plugins/ directory or fetch %s\n' "${REPO_GIT_URL}" >&2
  exit 1
}

if [[ "${DRY_RUN}" -eq 0 ]]; then
  resolve_repo_root
  mkdir -p -- "${TARGET_DIR}"
  # Re-verify resolved TARGET_DIR after creation
  validate_target_dir "${TARGET_DIR}"
fi

INSTALLED_COUNT=0
for entry in "${CATALOG[@]}"; do
  IFS='|' read -r p_short p_camp p_title slug sdir dname mcp_url <<<"${entry}"
  if [[ "${PACK}" != "all" && "${p_short}" != "${PACK}" ]]; then
    continue
  fi

  installed_skill_name="monipix-${sdir}"
  dest_skill_dir="${TARGET_DIR}/${installed_skill_name}"
  if [[ "${DRY_RUN}" -eq 1 ]]; then
    printf '[dry-run] install %-28s (%s) -> %s (SKILL.md + .mcp.json)\n' "${dname}" "${slug}" "${dest_skill_dir}"
  else
    src_skill_dir="${REPO_ROOT}/plugins/${slug}/skills/${sdir}"
    src_mcp_file="${REPO_ROOT}/plugins/${slug}/.mcp.json"
    if [[ ! -d "${src_skill_dir}" || ! -f "${src_mcp_file}" ]]; then
      printf 'Error: missing source files for %s under %s\n' "${slug}" "${REPO_ROOT}" >&2
      exit 1
    fi
    if [[ -e "${dest_skill_dir}" || -L "${dest_skill_dir}" ]]; then
      if [[ "${FORCE}" -ne 1 ]] && ! is_verified_monipix_skill_dir "${dest_skill_dir}"; then
        printf 'Error: destination "%s" already exists and is not a verified Monipix skill directory (pass --force to overwrite)\n' "${dest_skill_dir}" >&2
        exit 1
      fi
      rm -rf -- "${dest_skill_dir}"
    fi
    mkdir -p -- "${dest_skill_dir}"
    cp -R -- "${src_skill_dir}/." "${dest_skill_dir}/"
    awk -v new_name="${installed_skill_name}" '
      NR == 2 && $0 ~ /^name:[[:space:]]*/ { print "name: " new_name; next }
      { print }
    ' "${src_skill_dir}/SKILL.md" > "${dest_skill_dir}/SKILL.md"
    cp -- "${src_mcp_file}" "${dest_skill_dir}/.mcp.json"
    printf 'Installed %-28s -> %s\n' "${dname}" "${dest_skill_dir}"
  fi
  INSTALLED_COUNT=$((INSTALLED_COUNT + 1))
done

CAMPAIGN_ID="$(pack_campaign_for "${PACK}")"
ACTION_WORD="installed"
if [[ "${DRY_RUN}" -eq 1 ]]; then
  ACTION_WORD="previewed"
fi
printf '\nDone (%s %s skills; pack=%s).\n' "${ACTION_WORD}" "${INSTALLED_COUNT}" "${PACK}"
printf 'First tool invocation opens browser OAuth 2.1 sign-in automatically (no API key required).\n'
if [[ "${PACK}" != "all" ]]; then
  printf 'Explore %s pack tools on web: https://monipix.com/tools?utm_source=codex&utm_medium=github_docs&utm_campaign=%s\n' "${PACK}" "${CAMPAIGN_ID}"
fi
printf 'Manage Monipix account & credits: %s\n' "${ACCOUNT_URL}"
