#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="${SCRIPT_DIR}/skills"

MODE="copy"
PRESET="all"
TARGET="antigravity"
CUSTOM_PATH=""

SHOPIFY_SKILLS=(
  shopify shopify-liquid-themes liquid-theme-standards liquid-theme-a11y
  shopify-theme-optimization shopify-liquid shopify-use-shopify-cli
)

DESIGN_SKILLS=(
  hallmark ui-ux-pro-max frontend-design design-taste-frontend
  landing-page-design responsive-design animate-ui vercel-react-view-transitions
)

MOTION_SKILLS=(
  cinematic-gsap-lenis-motion-system scroll-experience threejs-skills threejs-react-three-fiber
  gsap-core gsap-scrolltrigger gsap-timeline gsap-plugins gsap-utils
  gsap-frameworks gsap-react gsap-performance
)

SEO_SKILLS=(
  seo-audit ai-seo programmatic-seo schema structured-data-audit
)

MARKETING_SKILLS=(
  ads ad-creative cro ab-testing analytics attribution conversion-tracking
  copywriting copy-editing emails react-email sms popups reverse-engineer-marketing
)

DEV_SKILLS=(
  find-skills gstack brainstorming writing-plans executing-plans systematic-debugging
  test-driven-development browser-qa playwriter web-perf verification-before-completion
  vercel-react-best-practices vercel-composition-patterns supabase ai-sdk
  requesting-code-review receiving-code-review github
)

CLONE_SKILLS=(
  reverse-engineer-anything reverse-engineer-marketing
  replica-recon replica-architect replica-brand replica-design
  replica-build replica-backend replica-diff replica-test
  replica-deploy replica-launch replica-entrepreneur
)

SECURITY_SKILLS=(
  testing-api-security-with-owasp-top-10
  testing-api-authentication-weaknesses
  testing-api-for-broken-object-level-authorization
  testing-for-broken-access-control
  testing-for-xss-vulnerabilities
  testing-cors-misconfiguration
  testing-oauth2-implementation-flaws
  testing-jwt-token-security
  testing-for-sensitive-data-exposure
  implementing-secrets-scanning-in-ci-cd
  securing-github-actions-workflows
  performing-security-headers-audit
  securing-serverless-functions
  implementing-api-rate-limiting-and-throttling
)

usage() {
  cat <<'EOF'
Usage: ./install.sh [OPTIONS]

Presets (choose one, default: --all):
  --all         Install all 90 curated skills (default)
  --shopify     Install Shopify & E-Commerce skills + core Dev workflow
  --design      Install UI/UX, Brand & Motion Design skills
  --motion      Install Lenis, GSAP & Three.js 3D motion skills
  --seo         Install SEO & AI Search skills
  --marketing   Install Performance Marketing, CRO, Ads, Funnel & SEO skills
  --dev         Install Development, gstack, QA & Performance skills
  --clone       Install Reverse Engineering & Replica cloning suite
  --security    Install Application, API, Storefront & CI/CD Security skills

LLM Targets (choose one, default: --target antigravity):
  --target antigravity   ~/.gemini/config/skills
  --target claude        ~/.claude/skills (Claude Code)
  --target codex         ~/.codex/skills (OpenAI Codex)
  --target cursor        ~/.cursor/skills (Cursor)
  --target opencode      ~/.config/opencode/skills (OpenCode)
  --target agents        ~/.agents/skills (Universal Agent Skills standard)
  --target all           Install into ALL major LLM skill directories above
  --path <dir>           Install into a custom directory (e.g. ./.agents/skills)

Options:
  --symlink              Symlink skill folders instead of copying (easy `git pull` updates)
  -h, --help             Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --symlink) MODE="symlink" ;;
    --all) PRESET="all" ;;
    --shopify) PRESET="shopify" ;;
    --design) PRESET="design" ;;
    --motion) PRESET="motion" ;;
    --seo) PRESET="seo" ;;
    --marketing) PRESET="marketing" ;;
    --dev) PRESET="dev" ;;
    --clone) PRESET="clone" ;;
    --security) PRESET="security" ;;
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

SELECTED_SKILLS=()
case "${PRESET}" in
  all)
    for d in "${SOURCE_DIR}"/*; do
      [[ -d "$d" ]] && SELECTED_SKILLS+=("$(basename "$d")")
    done
    ;;
  shopify)
    SELECTED_SKILLS=("${SHOPIFY_SKILLS[@]}" gstack systematic-debugging verification-before-completion github)
    ;;
  design)
    SELECTED_SKILLS=("${DESIGN_SKILLS[@]}" "${MOTION_SKILLS[@]}")
    ;;
  motion)
    SELECTED_SKILLS=("${MOTION_SKILLS[@]}")
    ;;
  seo)
    SELECTED_SKILLS=("${SEO_SKILLS[@]}")
    ;;
  marketing)
    SELECTED_SKILLS=("${MARKETING_SKILLS[@]}" "${SEO_SKILLS[@]}")
    ;;
  dev)
    SELECTED_SKILLS=("${DEV_SKILLS[@]}")
    ;;
  clone)
    SELECTED_SKILLS=("${CLONE_SKILLS[@]}")
    ;;
  security)
    SELECTED_SKILLS=("${SECURITY_SKILLS[@]}")
    ;;
esac

TARGET_DIRS=()
if [[ -n "${CUSTOM_PATH}" ]]; then
  TARGET_DIRS=("${CUSTOM_PATH}")
else
  case "${TARGET}" in
    antigravity) TARGET_DIRS=("${HOME}/.gemini/config/skills") ;;
    claude)      TARGET_DIRS=("${HOME}/.claude/skills") ;;
    codex)       TARGET_DIRS=("${HOME}/.codex/skills") ;;
    cursor)      TARGET_DIRS=("${HOME}/.cursor/skills") ;;
    opencode)    TARGET_DIRS=("${HOME}/.config/opencode/skills") ;;
    agents)      TARGET_DIRS=("${HOME}/.agents/skills") ;;
    all)
      TARGET_DIRS=(
        "${HOME}/.gemini/config/skills"
        "${HOME}/.claude/skills"
        "${HOME}/.codex/skills"
        "${HOME}/.cursor/skills"
        "${HOME}/.config/opencode/skills"
        "${HOME}/.agents/skills"
      )
      ;;
    *)
      echo "Unknown target: ${TARGET}" >&2
      usage
      exit 1
      ;;
  esac
fi

for target_dir in "${TARGET_DIRS[@]}"; do
  mkdir -p "${target_dir}"
  count=0
  for skill_name in "${SELECTED_SKILLS[@]}"; do
    skill_path="${SOURCE_DIR}/${skill_name}"
    if [[ ! -d "${skill_path}" ]]; then
      echo "Skipping missing skill: ${skill_name}" >&2
      continue
    fi

    dest="${target_dir}/${skill_name}"
    rm -rf "${dest}"
    if [[ "${MODE}" == "symlink" ]]; then
      ln -s "${skill_path}" "${dest}"
    else
      cp -R "${skill_path}" "${dest}"
    fi
    count=$((count + 1))
  done
  echo "✓ Installed ${count} skills (preset: ${PRESET}, mode: ${MODE}) → ${target_dir}"
done

echo ""
echo "Done! Restart your AI coding tool (or start a new session) to load the skills."
