#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="${SCRIPT_DIR}/skills"
MANIFEST="${SCRIPT_DIR}/skills.manifest.json"

MODE="copy"
TARGET="agents"
CUSTOM_PATH=""
DRY_RUN=false
UNINSTALL=false
LIST_ONLY=false
NO_BACKUP=false
PRESETS=()

usage() {
  cat <<'EOF'
Usage: ./install.sh [OPTIONS]

Presets (combinable! Default: --essential):
  --essential   Install core Essential skills across all departments (default)
  --all         Install all curated skills from skills.manifest.json
  --shopify     Shopify & E-Commerce skills (includes nb-shopify-pdp-workflow)
  --design      UI/UX & Brand Design skills
  --motion      Lenis, GSAP & Three.js 3D motion skills
  --seo         SEO, AI Search & Structured Data skills
  --marketing   Performance Marketing, CRO, Ads & Retention skills
  --dev         Development, gstack, React/Headless, Supabase & QA skills
  --security    Application, API, Storefront & CI/CD Security skills

LLM Targets (default: --target agents):
  --target agents        ~/.agents/skills (Universal Agent Skills standard)
  --target claude        ~/.claude/skills (Claude Code)
  --target codex         ~/.codex/skills (OpenAI Codex)
  --target cursor        ~/.cursor/skills (Cursor)
  --target antigravity   ~/.gemini/config/skills (Antigravity / Gemini)
  --target opencode      ~/.config/opencode/skills (OpenCode)
  --target all           Install into ALL 6 directories above
  --path <dir>           Install into a custom directory (e.g. ./.agents/skills)

Actions & Safety Options:
  --symlink              Symlink skill folders instead of copying (easy `git pull` updates)
  --dry-run              Preview changes without modifying disk
  --list                 List available presets and skills from skills.manifest.json
  --uninstall            Remove selected skills from target directory
  --no-backup            Overwrite existing folders without creating .backups/
  -h, --help             Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --symlink)    MODE="symlink" ;;
    --dry-run)    DRY_RUN=true ;;
    --list)       LIST_ONLY=true ;;
    --uninstall)  UNINSTALL=true ;;
    --no-backup)  NO_BACKUP=true ;;
    --essential|--all|--shopify|--design|--motion|--seo|--marketing|--dev|--security)
      PRESETS+=("${1#--}")
      ;;
    --target)
      shift
      [[ $# -gt 0 ]] || { echo "Missing value for --target" >&2; exit 1; }
      TARGET="$1"
      ;;
    --path)
      shift
      [[ $# -gt 0 ]] || { echo "Missing value for --path" >&2; exit 1; }
      CUSTOM_PATH="$1"
      ;;
    -h|--help) usage; exit 0 ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
  shift
done

if [[ "${LIST_ONLY}" == true ]]; then
  python3 - "${MANIFEST}" <<'PY'
import json, sys
with open(sys.argv[1]) as f:
    m = json.load(f)
ess = [k for k, v in m["skills"].items() if v["tier"] == "essential"]
print(f"essential ({len(ess)}): {', '.join(ess)}\n")
for p, items in m["presets"].items():
    print(f"{p} ({len(items)}): {', '.join(items)}\n")
PY
  exit 0
fi

if [[ ${#PRESETS[@]} -eq 0 ]]; then
  PRESETS=("essential")
fi

SELECTED_SKILLS=()
while IFS= read -r line; do
  [[ -n "${line}" ]] && SELECTED_SKILLS+=("${line}")
done < <(python3 - "${MANIFEST}" "${PRESETS[@]}" <<'PY'
import json, sys
with open(sys.argv[1]) as f:
    m = json.load(f)
presets = sys.argv[2:]
seen = set()
out = []
for p in presets:
    if p == "all":
        items = sorted(m["skills"].keys())
    elif p == "essential":
        items = sorted([k for k, v in m["skills"].items() if v["tier"] == "essential"])
    else:
        items = m["presets"].get(p, [])
    for s in items:
        if s not in seen:
            seen.add(s)
            out.append(s)
for s in out:
    print(s)
PY
)

TARGET_DIRS=()
if [[ -n "${CUSTOM_PATH}" ]]; then
  TARGET_DIRS=("${CUSTOM_PATH}")
else
  case "${TARGET}" in
    agents)      TARGET_DIRS=("${HOME}/.agents/skills") ;;
    claude)      TARGET_DIRS=("${HOME}/.claude/skills") ;;
    codex)       TARGET_DIRS=("${HOME}/.codex/skills") ;;
    cursor)      TARGET_DIRS=("${HOME}/.cursor/skills") ;;
    antigravity) TARGET_DIRS=("${HOME}/.gemini/config/skills") ;;
    opencode)    TARGET_DIRS=("${HOME}/.config/opencode/skills") ;;
    all)
      TARGET_DIRS=(
        "${HOME}/.agents/skills"
        "${HOME}/.claude/skills"
        "${HOME}/.codex/skills"
        "${HOME}/.cursor/skills"
        "${HOME}/.gemini/config/skills"
        "${HOME}/.config/opencode/skills"
      )
      ;;
    *)
      echo "Unknown target: ${TARGET}" >&2
      usage
      exit 1
      ;;
  esac
fi

TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
PRESET_LABEL="${PRESETS[*]}"

for target_dir in "${TARGET_DIRS[@]}"; do
  if [[ "${DRY_RUN}" == false ]]; then
    mkdir -p "${target_dir}"
  fi

  installed=0
  backed_up=0
  removed=0

  for skill_name in "${SELECTED_SKILLS[@]}"; do
    skill_path="${SOURCE_DIR}/${skill_name}"
    dest="${target_dir}/${skill_name}"

    if [[ "${UNINSTALL}" == true ]]; then
      if [[ -e "${dest}" || -L "${dest}" ]]; then
        if [[ "${DRY_RUN}" == true ]]; then
          echo "  [dry-run] would remove ${dest}"
        else
          rm -rf "${dest}"
        fi
        removed=$((removed + 1))
      fi
      continue
    fi

    [[ -d "${skill_path}" ]] || { echo "Skipping missing skill: ${skill_name}" >&2; continue; }

    if [[ -e "${dest}" || -L "${dest}" ]]; then
      if [[ -L "${dest}" && "$(readlink "${dest}")" == "${skill_path}" ]]; then
        : # Already symlinked to this repo
      elif [[ "${NO_BACKUP}" == false && -e "${dest}" && ! -L "${dest}" ]]; then
        backup_dir="${target_dir}/.backups/${skill_name}-${TIMESTAMP}"
        if [[ "${DRY_RUN}" == true ]]; then
          echo "  [dry-run] would backup ${dest} -> ${backup_dir}"
        else
          mkdir -p "${target_dir}/.backups"
          mv "${dest}" "${backup_dir}"
        fi
        backed_up=$((backed_up + 1))
      else
        if [[ "${DRY_RUN}" == false ]]; then
          rm -rf "${dest}"
        fi
      fi
    fi

    if [[ "${DRY_RUN}" == true ]]; then
      echo "  [dry-run] would install ${skill_name} (${MODE}) -> ${dest}"
    else
      rm -rf "${dest}"
      if [[ "${MODE}" == "symlink" ]]; then
        ln -s "${skill_path}" "${dest}"
      else
        cp -R "${skill_path}" "${dest}"
      fi
    fi
    installed=$((installed + 1))
  done

  if [[ "${UNINSTALL}" == true ]]; then
    echo "✓ Uninstalled ${removed} skills from ${target_dir} (dry-run: ${DRY_RUN})"
  else
    echo "✓ Installed ${installed} skills (${backed_up} backed up) [presets: ${PRESET_LABEL}, mode: ${MODE}, dry-run: ${DRY_RUN}] -> ${target_dir}"
  fi
done

echo ""
echo "Done! Restart your AI coding tool (or start a new session) to load changes."
