#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${REPO_DIR}"

echo "1. Checking bash syntax for install.sh..."
bash -n install.sh

echo "2. Validating skills.manifest.json and SKILL.md files..."
python3 - <<'PY'
import json, os

with open("skills.manifest.json") as f:
    manifest = json.load(f)

skills_dir = "skills"
disk_skills = sorted([d for d in os.listdir(skills_dir) if os.path.isdir(os.path.join(skills_dir, d))])
manifest_skills = sorted(manifest["skills"].keys())

assert disk_skills == manifest_skills, (
    f"Manifest drift!\nOnly on disk: {set(disk_skills) - set(manifest_skills)}\n"
    f"Only in manifest: {set(manifest_skills) - set(disk_skills)}"
)

for s in disk_skills:
    skill_md = os.path.join(skills_dir, s, "SKILL.md")
    assert os.path.isfile(skill_md), f"Missing SKILL.md in {s}"
    with open(skill_md, "r", encoding="utf-8", errors="replace") as f:
        head = f.read(1500)
    assert head.startswith("---"), f"{s}/SKILL.md missing YAML frontmatter"
    assert "name:" in head and "description:" in head, f"{s}/SKILL.md missing name or description"

for root, dirs, files in os.walk(skills_dir):
    for name in dirs + files:
        p = os.path.join(root, name)
        assert not (os.path.islink(p) and not os.path.exists(p)), f"Broken symlink: {p}"

print(f"✓ Validated {len(disk_skills)} skills, zero broken symlinks, zero manifest drift.")
PY

echo "3. Running skill evaluation checks..."
python3 evals/check-evals.py

echo "4. Running install.sh --list and --dry-run smoke test..."
./install.sh --list >/dev/null
./install.sh --shopify --seo --dry-run --path /tmp/nb-skill-smoke-test >/dev/null

echo "All repository validation checks passed!"
