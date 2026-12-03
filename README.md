<div align="center">

<img src="./assets/banner.svg" alt="Noir & Blanco Universal AI Skills Pack" width="100%" />

<br />

[![Skills](https://img.shields.io/badge/Skills-90_Curated-111111?style=for-the-badge)](./CATALOG.md)
[![OS](https://img.shields.io/badge/OS-macOS_%7C_Linux_%7C_Windows-6E40C9?style=for-the-badge)](#quick-install)
[![LLMs](https://img.shields.io/badge/LLMs-Claude_%7C_Codex_%7C_Cursor_%7C_Antigravity_%7C_OpenCode-0A66C2?style=for-the-badge)](#supported-llms)

</div>

---

## Prerequisites

Install these on each developer's machine before running the skill installer:

| Tool | macOS | Windows | Linux |
| :--- | :--- | :--- | :--- |
| **Node.js & npm** | `brew install node` | `winget install OpenJS.NodeJS.LTS` | `curl -fsSL https://deb.nodesource.com/setup_lts.x \| sudo -E bash - && sudo apt-get install -y nodejs` |
| **Git** | `xcode-select --install` | `winget install Git.Git` | `sudo apt-get install -y git` |
| **Shopify CLI** *(for store/theme/app work)* | `brew install shopify-cli` | `npm install -g @shopify/cli` | `npm install -g @shopify/cli` |

---

## Quick Install

Works across **macOS, Linux, and Windows** using the open **`SKILL.md`** standard for **Claude Code, Codex, Cursor, Antigravity, and OpenCode**.

**Universal (Any OS via `npx skills`):**
```bash
npx skills add noir-and-blanco/ai-skill -g -y
```

**macOS / Linux (`install.sh`):**
```bash
git clone https://github.com/noir-and-blanco/ai-skill.git && cd ai-skill && chmod +x install.sh
./install.sh --target all --symlink
```

**Windows PowerShell (`install.ps1`):**
```powershell
git clone https://github.com/noir-and-blanco/ai-skill.git; cd ai-skill
.\install.ps1 -Target all
```

> **After installing:** Restart your AI coding tool (or start a new session) so it loads the new skills. With `--symlink`, teammates can run `git pull` anytime to get new skills.

---

## Departments & Role Presets

Install everything with `--all` (default), or pick a single department (`--<preset>` on macOS/Linux, `-Preset <preset>` on Windows).  
See **[CATALOG.md](./CATALOG.md)** for the full 90-skill directory.

| Department | Count | Preset | Key Skills |
| :--- | :---: | :--- | :--- |
| **[Shopify & E-Commerce](./CATALOG.md#1-shopify--e-commerce-7)** | 7 | `shopify` | `shopify`, `shopify-liquid-themes`, `liquid-theme-a11y`, `shopify-theme-optimization` |
| **[UI/UX, Brand & Motion](./CATALOG.md#2-uiux-brand--motion-design-20)** | 20 | `design` / `motion` | `hallmark`, `ui-ux-pro-max`, `cinematic-gsap-lenis-motion-system`, `gsap-*`, `threejs-*` |
| **[SEO & AI Search](./CATALOG.md#3-seo--ai-search-5)** | 5 | `seo` | `seo-audit`, `ai-seo`, `schema`, `structured-data-audit`, `programmatic-seo` |
| **[Marketing, CRO & Analytics](./CATALOG.md#4-performance-marketing-cro--analytics-14)** | 14 | `marketing` | `ads`, `ad-creative`, `cro`, `ab-testing`, `conversion-tracking`, `emails`, `react-email` |
| **[Dev, Headless & QA](./CATALOG.md#5-development-headless--qa-18)** | 18 | `dev` | `find-skills`, `gstack`, `vercel-react-best-practices`, `supabase`, `ai-sdk`, `playwriter` |
| **[Reverse Eng. & Cloning](./CATALOG.md#6-reverse-engineering--replica-cloning-12)** | 12 | `clone` | `reverse-engineer-anything`, `replica-recon` → `replica-launch` |
| **[App & Storefront Security](./CATALOG.md#7-application-api--storefront-security-14)** | 14 | `security` | `performing-security-headers-audit`, `testing-for-xss-vulnerabilities`, `implementing-secrets-scanning-in-ci-cd` |

> **Need more skills on demand?** This pack includes **`find-skills`** ([skills.sh/vercel-labs/skills/find-skills](https://www.skills.sh/vercel-labs/skills/find-skills))—just ask your AI tool to *"find a skill for X"* or run `npx skills find <topic>` and `npx skills add <owner/repo@skill> -g -y` to install any new skill from [skills.sh](https://www.skills.sh/).

---

## Supported LLMs

Pass `--target <name>` (macOS/Linux) or `-Target <name>` (Windows):

| Target | Path |
| :--- | :--- |
| `all` | Installs into **all 6** directories below |
| `claude` | `~/.claude/skills` |
| `codex` | `~/.codex/skills` |
| `cursor` | `~/.cursor/skills` |
| `antigravity` *(default)* | `~/.gemini/config/skills` |
| `opencode` | `~/.config/opencode/skills` |
| `agents` | `~/.agents/skills` |

> Use `--path ./.agents/skills` (or `-CustomPath .\.agents\skills`) to scope skills to a single project repo.

---

## Shopify Team Onboarding & Security

1. **Invite as Team Member (Never Share Owner Login):** Add each developer in **Shopify Partner Dashboard → Settings → Team** with only the development stores, apps, or collaborator stores they need.
2. **Authenticate per Developer:** Each teammate logs into Shopify CLI with **their own Partner Team account** so CLI/AI access is automatically scoped to their permissions:
   ```bash
   shopify theme list --store <assigned-store.myshopify.com>
   ```
3. **Protect Live Stores:** Always pass `--store <store-domain.myshopify.com>` explicitly and push theme edits to an unpublished/staging theme (`shopify theme push --unpublished`) or a development store before publishing live.
