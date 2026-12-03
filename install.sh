#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="${SCRIPT_DIR}/skills"
TARGET_DIR="${HOME}/.gemini/config/skills"
MODE="copy"

if [[ "${1:-}" == "--symlink" ]]; then
  MODE="symlink"
elif [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
  echo "Usage: ./install.sh [--symlink]"
  echo "  Default: copies all skill folders into ~/.gemini/config/skills/"
  echo "  --symlink: symlinks each skill folder (easy updates via git pull)"
  exit 0
fi

mkdir -p "${TARGET_DIR}"

count=0
for skill_path in "${SOURCE_DIR}"/*; do
  [[ -d "${skill_path}" ]] || continue
  skill_name="$(basename "${skill_path}")"
  dest="${TARGET_DIR}/${skill_name}"

  rm -rf "${dest}"
  if [[ "${MODE}" == "symlink" ]]; then
    ln -s "${skill_path}" "${dest}"
  else
    cp -R "${skill_path}" "${dest}"
  fi
  echo "Installed (${MODE}): ${skill_name}"
  count=$((count + 1))
done

echo ""
echo "Done! Installed ${count} skills into ${TARGET_DIR}."
echo "Restart Antigravity (or start a new session) to load the skills."
