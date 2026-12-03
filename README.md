<div align="center">

<img src="./assets/banner.svg" alt="Noir & Blanco AI Engineering & Ops Standard" width="100%" />

<br />

[![Skills](https://img.shields.io/badge/Skills-80_Curated-111111?style=for-the-badge)](./CATALOG.md)
[![Core](https://img.shields.io/badge/Default_Pack-22_Essential-0A66C2?style=for-the-badge)](#quick-install)
[![OS](https://img.shields.io/badge/OS-macOS_%7C_Linux_%7C_Windows-6E40C9?style=for-the-badge)](#prerequisites)

</div>

---

## Prerequisites

| Tool | macOS | Windows | Linux |
| :--- | :--- | :--- | :--- |
| **Node.js & npm** | `brew install node` | `winget install OpenJS.NodeJS.LTS` | `curl -fsSL https://deb.nodesource.com/setup_lts.x \| sudo -E bash - && sudo apt-get install -y nodejs` |
| **Git** | `xcode-select --install` | `winget install Git.Git` | `sudo apt-get install -y git` |
| **Shopify CLI** *(store/theme/app work)* | `brew install shopify-cli` | `npm install -g @shopify/cli` | `npm install -g @shopify/cli` |

---

## Quick Install

**Recommended (22-Skill Core Pack default):** Use `install.sh` (macOS/Linux) or `install.ps1` (Windows). Both default to `--essential` (22 core skills) to prevent context bloat, automatically back up existing custom skills into `.backups/`, and support combinable presets (`--shopify --seo`), `--dry-run`, `--list`, and `--uninstall`.

**macOS / Linux (`install.sh`):**
```bash
git clone https://github.com/noir-and-blanco/ai-skill.git && cd ai-skill && chmod +x install.sh

# Default: 22 Essential skills -> ~/.agents/skills
./install.sh --symlink

# Combine role presets for any LLM:
./install.sh --shopify --seo --target claude --symlink
./install.sh --all --dry-run
```

**Windows PowerShell (`install.ps1`):**
```powershell
git clone https://github.com/noir-and-blanco/ai-skill.git; cd ai-skill
.\install.ps1
.\install.ps1 -Preset shopify,seo -Target claude
```

**Alternative — Full 80-Skill Install (`npx skills`):**
> **Note:** `npx skills add` installs the **entire 80-skill repository** (it does not filter by the 22-skill Core Pack). Use `install.sh` / `install.ps1` above if you want role-based presets.
```bash
npx skills add noir-and-blanco/ai-skill -g -y
```

> **After installing:** Restart your AI coding tool (or start a new session). With `--symlink`, run `git pull` anytime to update.

---

## Architecture

<img src="./assets/architecture.svg" alt="Noir & Blanco AI Operating System Architecture" width="100%" />

---

## Departments & Role Presets

All presets are driven by a single manifest ([skills.manifest.json](./skills.manifest.json)). See **[CATALOG.md](./CATALOG.md)** for all 80 skills and **[ATTRIBUTION.md](./ATTRIBUTION.md)** for upstream sources, commit hashes, and licenses.

| Department | Count | Preset | Highlights |
| :--- | :---: | :--- | :--- |
| **[Shopify & E-Commerce](./CATALOG.md#1-shopify--e-commerce-9)** | 9 | `shopify` | `nb-core-standard`, `nb-shopify-pdp-workflow`, `nb-figma-to-dawn`, `nb-launch-readiness`, `shopify` |
| **[UI/UX & Brand Design](./CATALOG.md#2-uiux--brand-design-7)** | 7 | `design` | `hallmark`, `ui-ux-pro-max`, `frontend-design`, `landing-page-design`, `design-taste-frontend` |
| **[Motion & 3D](./CATALOG.md#3-motion--3d-12)** | 12 | `motion` | `cinematic-gsap-lenis-motion-system`, `gsap-core`, `gsap-scrolltrigger`, `threejs-skills` |
| **[SEO & AI Search](./CATALOG.md#4-seo--ai-search-5)** | 5 | `seo` | `seo-audit`, `ai-seo`, `schema`, `structured-data-audit`, `programmatic-seo` |
| **[Marketing, CRO & Analytics](./CATALOG.md#5-performance-marketing-cro--analytics-14)** | 14 | `marketing` | `ads`, `ad-creative`, `cro`, `ab-testing`, `conversion-tracking`, `emails`, `react-email` |
| **[Dev, Headless & QA](./CATALOG.md#6-development-headless--qa-19)** | 19 | `dev` | `find-skills`, `gstack`, `vercel-react-best-practices`, `supabase`, `ai-sdk`, `playwriter`, `web-perf` |
| **[App & Storefront Security](./CATALOG.md#7-application-api--storefront-security-14)** | 14 | `security` | `performing-security-headers-audit`, `testing-api-security-with-owasp-top-10`, `testing-for-xss-vulnerabilities` |

> **Need more skills on demand?** Includes **`find-skills`** (`npx skills find <topic>` / `npx skills add <owner/repo@skill> -g -y`).

---

## Supported LLMs

Pass `--target <name>` (macOS/Linux) or `-Target <name>` (Windows). Default is `agents` (`~/.agents/skills`) to avoid duplicate loading:

| Target | Path |
| :--- | :--- |
| `agents` *(default)* | `~/.agents/skills` |
| `claude` | `~/.claude/skills` |
| `codex` | `~/.codex/skills` |
| `cursor` | `~/.cursor/skills` |
| `antigravity` | `~/.gemini/config/skills` |
| `opencode` | `~/.config/opencode/skills` |
| `all` | All 6 directories above |

> Use `--path ./.agents/skills` (or `-CustomPath .\.agents\skills`) to scope skills to a single project repo.

---

## Security & Shopify Guardrails

* **Authorized Security Testing Only:** Read **[SECURITY.md](./SECURITY.md)** before running any security skill—never test production customer data or run unthrottled/destructive requests.
* **Scoped Partner Access:** Invite each developer as a **Team member** in **Shopify Partner Dashboard → Settings → Team** (never share the Owner login) and authenticate per developer (`shopify theme list --store <store>.myshopify.com`).
* **Protect Live Stores:** Always pass `--store` explicitly and push to an unpublished theme (`shopify theme push --unpublished`) or dev store first.
* **Repo Validation & Skill Evals:** Run `./tests/validate-repo.sh` and `python3 evals/check-evals.py` (see **[evals/README.md](./evals/README.md)**) before pushing changes.
