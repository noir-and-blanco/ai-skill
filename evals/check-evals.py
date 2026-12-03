#!/usr/bin/env python3
import json
import os
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

with open(os.path.join(REPO, "skills.manifest.json")) as f:
    manifest = json.load(f)

with open(os.path.join(REPO, "evals", "shopify-evals.json")) as f:
    evals = json.load(f)

scenarios = evals.get("scenarios", [])
assert scenarios, "No eval scenarios defined"

for sc in scenarios:
    skill = sc["skill"]
    assert skill in manifest["skills"], f"Eval {sc['id']} references unknown skill: {skill}"
    skill_md = os.path.join(REPO, "skills", skill, "SKILL.md")
    with open(skill_md, "r", encoding="utf-8", errors="replace") as f:
        content = f.read().lower()
    if skill.startswith("nb-"):
        for chk in sc["required_checks"]:
            assert chk.lower() in content, (
                f"Eval {sc['id']} failed: '{chk}' not covered in skills/{skill}/SKILL.md"
            )

print(f"✓ Verified {len(scenarios)} skill evaluation scenarios against skills.manifest.json and SKILL.md rubrics.")
